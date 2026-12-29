#!/usr/bin/env bash
#
# lib-audit.sh — audit trail of harness warnings (spec 028, F9, #345).
# Sourced, never executed; defines functions only. Sourced after
# lib-bundle.sh (_resolve_data_dir) and lib-harness.sh
# (_harness_sanitize_into) by _audit_stage in post-merge and post-checkout.
#
# Public API:
#   tcs_audit_record <hook> <op> <gate> <tamper_list> <paths_file|"">
#     Appends one JSON line to <plugin data dir>/audit/harness.jsonl
#     (<plugin data dir> = _resolve_data_dir minus its trailing "/cache").
#     <gate>        ok | tamper | unavailable (_TCS_GATE_STATUS)
#     <tamper_list> newline list "<name> <reason>" (_TCS_GATE_TAMPER)
#     <paths_file>  "$TCS_AUDIT_TMP/paths": line 1
#                   "<paths_total>\t<escaped 0|1>\t<range>", then one
#                   sanitised critical path per line (harness_audit_paths)
#     No record when gate != tamper and the paths file is missing or empty,
#     nor when a record without paths repeats the repo, gate and tamper
#     list of the log's last line (dedup).
#     Prints nothing on stdout or stderr and returns 0 in every case,
#     including a missing lib, an unwritable dir and `set -u` callers.
#
# Record (SDD ADR-13), fields in this order: v, ts, repo, branch, hook, op,
# range, gate, tamper[] (max 10, file and reason cut at 64 chars),
# tamper_total, paths[] (max 20), paths_total, truncated, escaped. Every
# string goes through _harness_sanitize_into first (printable ASCII, 200
# chars), then `\` and `"` are escaped by parameter expansion, so the line
# is valid JSON and cannot break into a second record. Line cap 3,500 bytes
# including the LF: paths are dropped from the end until it fits, then
# tamper entries; a line that still does not fit is not written.
#
# Rotation (SDD ADR-14), as scripts/lib/audit_log.sh: at 1,024,000 bytes
# .1 -> .2 -> .3, the oldest overwritten. Guarded by a non-blocking mkdir
# lock "harness.jsonl.lock": busy -> rotation skipped, the line is still
# appended; an empty lock dir older than one minute is removed first.
#
# Test-only override: TCS_AUDIT_NOW, when set and non-empty, replaces the
# UTC timestamp (date -u +%Y-%m-%dT%H:%M:%SZ). Hooks never set it.
#
# bash 3.2 compatible: no associative arrays, no mapfile, no flock, no
# regex matching. JSON escaping uses no ${v//…/…} with a backslash in the
# replacement: bash 5.2 (patsub_replacement) turns "\\" held in a variable
# into "\" there, bash 3.2 does not; prefix/suffix removal is identical.

_TCS_AUDIT_MAX_LINE=3500
_TCS_AUDIT_ROTATE_AT=1024000
_TCS_AUDIT_MAX_PATHS=20
_TCS_AUDIT_MAX_TAMPER=10
_TCS_AUDIT_MAX_NAME=64

tcs_audit_record() {
  ( set +e; _tcs_audit_record_run "$@" ) </dev/null >/dev/null 2>&1
  return 0
}

# Sanitise $1, cut it to $2 chars when given, escape it for a JSON string
# into _tcs_audit_j; sets _tcs_audit_esc=true when sanitising changed it.
_tcs_audit_json_into() {
  local bs='\' dq='"' v
  _harness_sanitize_into "$1"
  [ "$_harness_san" = "$1" ] || _tcs_audit_esc=true
  v=$_harness_san
  [ -z "${2:-}" ] || v=${v:0:$2}
  _tcs_audit_escape_into "$v" "$bs"
  _tcs_audit_escape_into "$_tcs_audit_e" "$dq"
  _tcs_audit_j=$_tcs_audit_e
}

# Put a backslash before every $2 in $1, into _tcs_audit_e. Built from
# prefix/suffix removal only: ${v//pat/rep} with a backslash in rep gives
# different results under bash 3.2 and 5.2 (patsub_replacement), even with
# rep held in a variable.
_tcs_audit_escape_into() {
  local v="$1" c="$2" bs='\' out=""
  while :; do
    case "$v" in
      *"$c"*) out="$out${v%%"$c"*}$bs$c"; v=${v#*"$c"} ;;
      *) break ;;
    esac
  done
  _tcs_audit_e="$out$v"
}

# Join the first $2 elements of array named $1 with "," into _tcs_audit_join.
_tcs_audit_join_into() {
  local i=0 out="" item
  while [ "$i" -lt "$2" ]; do
    eval "item=\${$1[$i]}"
    out="$out${out:+,}$item"
    i=$((i + 1))
  done
  _tcs_audit_join=$out
}

# Rotate $1 when it holds at least _TCS_AUDIT_ROTATE_AT bytes.
_tcs_audit_rotate() {
  local f="$1" size
  [ -f "$f" ] || return 0
  size=$(wc -c < "$f")
  size=${size//[!0-9]/}
  [ -n "$size" ] && [ "$size" -ge "$_TCS_AUDIT_ROTATE_AT" ] || return 0
  rm -f "$f.3"
  [ -f "$f.2" ] && mv -f "$f.2" "$f.3"
  [ -f "$f.1" ] && mv -f "$f.1" "$f.2"
  mv -f "$f" "$f.1"
}

_tcs_audit_record_run() {
  local LC_ALL=C nl=$'\n' tab=$'\t'
  local hook="${1:-}" op="${2:-}" gate="${3:-}" tlist="${4:-}" pfile="${5:-}"
  local has_paths=0 data_dir audit log lock line rest name reason
  local ts repo branch range="" ptotal=0 pcount=0 pkept=0 ttotal=0 tkept=0
  local head_j tamper np nt trunc
  local _tcs_audit_esc=false _tcs_audit_j _tcs_audit_e _tcs_audit_join
  local -a tamper_j paths_j

  if [ -n "$pfile" ] && [ -f "$pfile" ] && [ -s "$pfile" ]; then has_paths=1; fi
  [ "$gate" = tamper ] || [ "$has_paths" -eq 1 ] || return 0
  type _resolve_data_dir >/dev/null 2>&1 || return 0
  type _harness_sanitize_into >/dev/null 2>&1 || return 0
  data_dir=$(_resolve_data_dir) || return 0
  [ -n "$data_dir" ] || return 0
  audit="${data_dir%/cache}/audit"
  log="$audit/harness.jsonl"
  lock="$log.lock"

  # Tamper entries.
  rest="$tlist$nl"
  while [ -n "$rest" ]; do
    line=${rest%%"$nl"*}
    rest=${rest#*"$nl"}
    [ -n "$line" ] || continue
    ttotal=$((ttotal + 1))
    [ "$tkept" -lt "$_TCS_AUDIT_MAX_TAMPER" ] || continue
    case "$line" in
      *' '*) name=${line% *} reason=${line##* } ;;
      *) name=$line reason="" ;;
    esac
    _tcs_audit_json_into "$name" "$_TCS_AUDIT_MAX_NAME"
    name=$_tcs_audit_j
    _tcs_audit_json_into "$reason" "$_TCS_AUDIT_MAX_NAME"
    tamper_j[$tkept]="{\"file\":\"$name\",\"reason\":\"$_tcs_audit_j\"}"
    tkept=$((tkept + 1))
  done

  # Critical paths: header "<paths_total>\t<escaped>\t<range>", then paths.
  if [ "$has_paths" -eq 1 ]; then
    {
      IFS= read -r line
      case "$line" in
        *"$tab"*"$tab"*)
          ptotal=${line%%"$tab"*}
          rest=${line#*"$tab"}
          [ "${rest%%"$tab"*}" != 1 ] || _tcs_audit_esc=true
          range=${rest#*"$tab"}
          ;;
      esac
      while IFS= read -r line || [ -n "$line" ]; do
        [ -n "$line" ] || continue
        pcount=$((pcount + 1))
        [ "$pkept" -lt "$_TCS_AUDIT_MAX_PATHS" ] || continue
        _tcs_audit_json_into "$line"
        paths_j[$pkept]="\"$_tcs_audit_j\""
        pkept=$((pkept + 1))
      done
    } < "$pfile"
    case "$ptotal" in ''|*[!0-9]*) ptotal=0 ;; esac
    [ "${#ptotal}" -le 9 ] || ptotal=999999999
    ptotal=$((10#$ptotal))
    [ "$ptotal" -ge "$pcount" ] || ptotal=$pcount
  fi

  if [ -n "${TCS_AUDIT_NOW:-}" ]; then
    ts=$TCS_AUDIT_NOW
  else
    ts=$(date -u +%Y-%m-%dT%H:%M:%SZ) || ts=""
  fi
  repo=$(git rev-parse --show-toplevel) || repo=""
  branch=$(git symbolic-ref -q --short HEAD) || branch=""
  [ -n "$branch" ] || branch="(detached)"

  _tcs_audit_json_into "$ts"; ts=$_tcs_audit_j
  _tcs_audit_json_into "$repo"; repo=$_tcs_audit_j
  _tcs_audit_json_into "$branch"; branch=$_tcs_audit_j
  _tcs_audit_json_into "$hook"; hook=$_tcs_audit_j
  _tcs_audit_json_into "$op"; op=$_tcs_audit_j
  _tcs_audit_json_into "$range"; range=$_tcs_audit_j
  _tcs_audit_json_into "$gate"; gate=$_tcs_audit_j

  head_j="{\"v\":1,\"ts\":\"$ts\",\"repo\":\"$repo\",\"branch\":\"$branch\",\"hook\":\"$hook\",\"op\":\"$op\",\"range\":\"$range\",\"gate\":\"$gate\""
  np=$pkept nt=$tkept
  while :; do
    _tcs_audit_join_into tamper_j "$nt"
    tamper=$_tcs_audit_join
    _tcs_audit_join_into paths_j "$np"
    trunc=false
    if [ "$np" -lt "$ptotal" ] || [ "$nt" -lt "$ttotal" ]; then trunc=true; fi
    line="$head_j,\"tamper\":[$tamper],\"tamper_total\":$ttotal,\"paths\":[$_tcs_audit_join],\"paths_total\":$ptotal,\"truncated\":$trunc,\"escaped\":$_tcs_audit_esc}"
    [ $(( ${#line} + 1 )) -gt "$_TCS_AUDIT_MAX_LINE" ] || break
    if [ "$np" -gt 0 ]; then
      np=$((np - 1))
    elif [ "$nt" -gt 0 ]; then
      nt=$((nt - 1))
    else
      return 0
    fi
  done

  # Dedup: a record without paths that repeats the repo, gate and tamper
  # list of the last line is not written. Inside an escaped string every
  # `"` follows a `\`, so the `,"` anchors cannot match string content.
  if [ "$has_paths" -eq 0 ] && [ -f "$log" ]; then
    rest=$(tail -n 1 "$log")
    case "$rest" in
      *",\"repo\":\"$repo\",\"branch\":\""*)
        case "$rest" in
          *",\"gate\":\"$gate\",\"tamper\":[$tamper],\"tamper_total\":$ttotal,\"paths\":"*)
            return 0 ;;
        esac ;;
    esac
  fi

  mkdir -p "$audit" || return 0
  if [ -d "$lock" ] && [ -n "$(find "$lock" -maxdepth 0 -mmin +1)" ]; then
    rmdir "$lock"
  fi
  if mkdir "$lock"; then
    _tcs_audit_rotate "$log"
    rmdir "$lock"
  fi
  printf '%s\n' "$line" >> "$log"
}
