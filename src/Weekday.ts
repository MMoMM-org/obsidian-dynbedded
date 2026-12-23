import type { Moment } from "moment";

// Weekday offsets inside a date token: {{FORMAT|D[±N]Day}} (#11).
// "DWed" = Wednesday of the current week, "D-1Wed" = Wednesday of last week.

export type WeekStart = "locale" | "monday" | "sunday";

export interface WeekdayOffset {
    weeks: number;  // whole weeks relative to the current week
    day: number;    // 0 = Sunday … 6 = Saturday (moment's day() numbering)
}

const DAY_NAMES = ["sun", "mon", "tue", "wed", "thu", "fri", "sat"];
const WEEKDAY_OFFSET_PATTERN = /^D([+-]?\d+)?(Sun|Mon|Tue|Wed|Thu|Fri|Sat)$/i;
const DAYS_PER_WEEK = 7;

export function parseWeekdayOffset(offset: string): WeekdayOffset | null {
    // The leading "D" is case-sensitive; only the day name is not.
    if (!offset.startsWith("D")) {
        return null;
    }
    const match = WEEKDAY_OFFSET_PATTERN.exec(offset);
    if (match === null) {
        return null;
    }
    return {
        weeks: match[1] === undefined ? 0 : Number(match[1]),
        day: DAY_NAMES.indexOf(match[2].toLowerCase()),
    };
}

// firstDayOfWeek: 0 = Sunday, 1 = Monday (same numbering as WeekdayOffset.day).
export function resolveWeekday(now: Moment, offset: WeekdayOffset, firstDayOfWeek: number): Moment {
    const daysSinceWeekStart = (now.day() - firstDayOfWeek + DAYS_PER_WEEK) % DAYS_PER_WEEK;
    const daysIntoWeek = (offset.day - firstDayOfWeek + DAYS_PER_WEEK) % DAYS_PER_WEEK;
    return now.clone()
        .subtract(daysSinceWeekStart, "days")
        .add(daysIntoWeek, "days")
        .add(offset.weeks, "weeks");
}

export function firstDayOfWeekFor(weekStart: WeekStart, now: Moment): number {
    switch (weekStart) {
        case "monday":
            return 1;
        case "sunday":
            return 0;
        case "locale":
            return now.localeData().firstDayOfWeek();
    }
}
