// Finds the heading a `#Header` subpath points at (#87).
// An exact match always wins; with ignoreCase, the first heading that matches
// regardless of letter case is the fallback. Returns -1 when nothing matches.
export function findHeadingIndex(headings: readonly { heading: string }[], header: string, ignoreCase: boolean): number {
    const exact = headings.findIndex(h => h.heading === header);
    if (exact !== -1 || !ignoreCase) {
        return exact;
    }
    const wanted = header.toLowerCase();
    return headings.findIndex(h => h.heading.toLowerCase() === wanted);
}
