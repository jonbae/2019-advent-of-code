const std = @import("std");

pub fn main() !void {
    const data = @embedFile("./src_file.txt");

    var flines = std.mem.tokenizeAny(u8, data, "\n");

    while (flines.next()) |line| {
        std.debug.print("{s}\n", .{line});
    }
}
