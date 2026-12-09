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
fn readNumber(comptime T: type, reader: *std.Io.Reader) !T {
    // Read charcters until it hits new line 
    const line = try reader.takeDelimiterExclusive('\n');
    // Remove spaces, tabs, and newlines
    const trimmed = std.mem.trim(u8, line, " \r\n\t");
    // Turns text number "10" into number so 10 of base 10
    return std.fmt.parseInt(T, trimmed, 10);
}

// Fibonacci 
fn fibonacci(param: u64) u64{
    return (fibonacci(u64, u8, u8));
}
fn fibonacci(param: u64, u64, u64){
    if (n == 0) return a;
    if (n == 1) return b;
    return fibonacci(n -1, b, a +b);
}

/// Main function to run
pub fn main() !void {
    // Print Zig version 
    std.debug.print("Zig version: {s}\n", .{builtin.zig_version_string});
    std.debug.print("Fibonacci({d}) = {d}\n", .{n, result});
    // A block of memory which is filled by the reader with input
    var stdin_buffer: [64]u8 = undefined;                   // memory to hold the input
    var stdin_reader = std.fs.File.stdin().reader(&buffer); // file reader for stdin, using the buffer
    const stdin = &stdin_reader.interface;                  // pointer to its reader
    const n = try readNumber(u64, stdin);    // reader one number  
}
