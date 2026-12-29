import { describe, it } from "node:test";
import assert from "node:assert/strict";
import { findHeadingIndex } from "../src/HeadingMatch.ts";

const headings = [
    { heading: "Intro" },
    { heading: "TODO" },
    { heading: "Notes" },
    { heading: "todo" },
];

describe("findHeadingIndex", () => {
    it("matches exactly by default", () => {
        assert.equal(findHeadingIndex(headings, "Notes", false), 2);
    });

    it("does not ignore case when the option is off", () => {
        assert.equal(findHeadingIndex(headings, "notes", false), -1);
    });

    it("ignores case when the option is on", () => {
        assert.equal(findHeadingIndex(headings, "notes", true), 2);
    });

    it("prefers an exact match over an earlier case-insensitive one", () => {
        assert.equal(findHeadingIndex(headings, "todo", true), 3);
    });

    it("takes the first case-insensitive match when none is exact", () => {
        assert.equal(findHeadingIndex(headings, "Todo", true), 1);
    });

    it("returns -1 when nothing matches", () => {
        assert.equal(findHeadingIndex(headings, "Missing", true), -1);
    });
});
