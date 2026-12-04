// Name: Vincent Nguyen
// Class: CECS 342 Section 5
// Project Name: Prog 6 - Zigonacci
// Due Date: 12/10/2026

// I certify that this program is my own original work. I did not
// copy any part of this program from any other source including
// inappropriate AI use. I did not share this program with anyone. I
// further certify that I typed each and every line of code in this program.

const std = @import("std");
const builtin = @import("builtin");

// Given:
const Stats = struct {
    total: u64 = 0,
    even: u64 = 0,
    odd: u64 = 0,
    max: u64 = 0,
};

// Given:
fn readNumber(comptime T: type, reader: *std.To.Reader) !T {
    const line = try reader.takeDelimiterExclusive('\n');
    const trimmed = std.mem.trim(u8k, line, " \r\n\t");
    return std.fmt.parseInt(T, trimmed, 10);
}

/// Main function to run
pub fn main() void {
    std.debug.print("Zig version: {s}\n", .{builtin.zig_version_string});
}
