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

// Given in assigment PDF output example:
// Holds the Collatz stats to be monitored
const Stats = struct {
    total: u64 = 0,
    even: u64 = 0,
    odd: u64 = 0,
    max: u64 = 0,
};

// Given in assignment PDF output example:
// Reads one line from the input and makes it as a number of type T
fn readNumber(comptime T: type, reader: *std.Io.Reader) !T {
    // Read characters until it hits new line
    const line = try reader.takeDelimiterExclusive('\n');

    // Remove spaces, tabs, and newlines
    const trimmed = std.mem.trim(u8, line, " \r\n\t");

    // Make the text as a base-10 integer
    return std.fmt.parseInt(T, trimmed, 10);
}

// Helper funcition for Fibonacci based on Youtube video of "What are Tail Recursive Methods" at 4:23
// Modified for zig tail recursion with accumulators method 3 of the doc provided.
fn fibCall(n: u64) u64 {
    return (fibonacci(n, 0, 1));
}
fn fibonacci(n: u64, a: u64, b: u64) u64 {
    if (n == 0) return a;
    if (n == 1) return b;
    return fibonacci(n - 1, b, a + b);
}

// Run Collatz and collect the stats
fn collatzSequence(n: u64) Stats {
    var current: u64 = n;
    var stats = Stats{};
    std.debug.print("Collatz sequence starting from {d}: ", .{n});

    // We stop Collatz at 1
    while (current > 1) {
        // Print each collatz number after each other.
        std.debug.print("{d} ", .{current});

        // Check the max number first before storing
        if (current > stats.max) {
            stats.max = current;
        }

        // Since this happens no matter what we add one to the operation.
        stats.total += 1;

        // If current is odd do 3 * current + 1
        if (current % 2 != 0) {
            current = 3 * current + 1;
            stats.odd += 1;
        } else {
            // We divide by two
            current = current / 2;
            stats.even += 1;
        }
    }
    // Since the loop stops at 1 before counting it we add it here.
    stats.odd += 1;
    stats.total += 1;
    std.debug.print("{d}\n\n", .{current});
    return stats;
}

/// Main function to run
pub fn main() !void {
    // Print Zig version
    // std.debug.print("Zig version: {s}\n", .{builtin.zig_version_string});

    // A block of memory which is filled by the reader with input
    var stdin_buffer: [64]u8 = undefined; // memory to hold the input
    var stdin_reader = std.fs.File.stdin().reader(&stdin_buffer); // file read for stdin, using the buffer
    const stdin = &stdin_reader.interface; // pointer to its reader
    const n = try readNumber(u64, stdin); // reader one number

    // Compute Fibonacci number
    const result = fibCall(n);
    std.debug.print("Fibonacci({d}) = {d}\n", .{ n, result });

    // Print the stats to look like the example out in given pdf.
    const stats = collatzSequence(result);
    std.debug.print("Total numbers in sequence: {d}\n", .{stats.total});
    std.debug.print("Even count: {d}\n", .{stats.even});
    std.debug.print("Odd count: {d}\n", .{stats.odd});
    std.debug.print("Max number: {d}\n", .{stats.max});
}
