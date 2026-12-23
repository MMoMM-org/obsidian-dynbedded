import { describe, it } from "node:test";
import assert from "node:assert/strict";
import moment from "moment";
import "moment/locale/de.js";
import { firstDayOfWeekFor, parseWeekdayOffset, resolveWeekday } from "../src/Weekday.ts";

// Loading a locale file also makes it moment's global locale; keep the default.
moment.locale("en");

// 2026-12-23 is a Wednesday.
const WEDNESDAY = () => moment("2026-12-23T10:30:00");
const SUNDAY = () => moment("2026-12-27T10:30:00");
const ymd = (m: moment.Moment) => m.format("YYYY-MM-DD");

describe("parseWeekdayOffset", () => {
    it("parses a weekday without a week offset", () => {
        assert.deepEqual(parseWeekdayOffset("DWed"), { weeks: 0, day: 3 });
    });

    it("parses negative, positive and unsigned week offsets", () => {
        assert.deepEqual(parseWeekdayOffset("D-1Wed"), { weeks: -1, day: 3 });
        assert.deepEqual(parseWeekdayOffset("D+2Mon"), { weeks: 2, day: 1 });
        assert.deepEqual(parseWeekdayOffset("D3Sun"), { weeks: 3, day: 0 });
    });

    it("accepts the day name in any case", () => {
        assert.deepEqual(parseWeekdayOffset("Dfri"), { weeks: 0, day: 5 });
        assert.deepEqual(parseWeekdayOffset("DSAT"), { weeks: 0, day: 6 });
    });

    it("returns null for existing offset forms and unknown input", () => {
        for (const offset of ["-1", "5", "P-1D", "P1W", "Wed", "dWed", "D-Wed", "DWednesday", "D-1", ""]) {
            assert.equal(parseWeekdayOffset(offset), null, offset);
        }
    });
});

describe("resolveWeekday", () => {
    it("resolves days of the current Monday-based week", () => {
        const now = WEDNESDAY();
        assert.equal(ymd(resolveWeekday(now, { weeks: 0, day: 1 }, 1)), "2026-12-21");
        assert.equal(ymd(resolveWeekday(now, { weeks: 0, day: 3 }, 1)), "2026-12-23");
        assert.equal(ymd(resolveWeekday(now, { weeks: 0, day: 0 }, 1)), "2026-12-27");
    });

    it("resolves days of the current Sunday-based week", () => {
        const now = WEDNESDAY();
        assert.equal(ymd(resolveWeekday(now, { weeks: 0, day: 0 }, 0)), "2026-12-20");
        assert.equal(ymd(resolveWeekday(now, { weeks: 0, day: 6 }, 0)), "2026-12-26");
    });

    it("treats Sunday as the last day of a Monday-based week", () => {
        const now = SUNDAY();
        assert.equal(ymd(resolveWeekday(now, { weeks: 0, day: 1 }, 1)), "2026-12-21");
        assert.equal(ymd(resolveWeekday(now, { weeks: 0, day: 1 }, 0)), "2026-12-28");
    });

    it("applies the week offset across a year boundary", () => {
        const now = WEDNESDAY();
        assert.equal(ymd(resolveWeekday(now, { weeks: -1, day: 3 }, 1)), "2026-12-16");
        assert.equal(ymd(resolveWeekday(now, { weeks: 2, day: 1 }, 1)), "2027-01-04");
    });

    it("follows the locale's week start only for the locale setting", () => {
        const english = WEDNESDAY().locale("en");
        const german = WEDNESDAY().locale("de");
        assert.equal(firstDayOfWeekFor("locale", english), 0);
        assert.equal(firstDayOfWeekFor("locale", german), 1);
        assert.equal(firstDayOfWeekFor("monday", english), 1);
        assert.equal(firstDayOfWeekFor("sunday", german), 0);
    });

    it("keeps the time of day and does not mutate its input", () => {
        const now = WEDNESDAY();
        const result = resolveWeekday(now, { weeks: -1, day: 1 }, 1);
        assert.equal(result.format("HH:mm"), "10:30");
        assert.equal(now.format("YYYY-MM-DD HH:mm"), "2026-12-23 10:30");
    });
});
