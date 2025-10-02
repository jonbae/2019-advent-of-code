const std = @import("std");
const testing = std.testing;

pub fn main() !void {
    const data = @embedFile("./input.txt");

    var flines = std.mem.tokenizeAny(u8, data, "\n");

    var result: u32 = 0;
    while (flines.next()) |line| {
        // std.debug.print("{s}\n", .{line});
        const num: u32 = try std.fmt.parseInt(u32, line, 10);
        result += computep2(num, 0);
    }
    std.debug.print("{}\n", .{result});
}

fn compute(number: u32) u32 {
    return (number / 3) - 2;
}

fn computep2(number: u32, sum: u32) u32 {
    if (number < 9) {
        return sum;
    }
    const next_num = (number / 3) - 2;
    return computep2(next_num, sum + next_num);
}

test "compute rocket fuel p1" {
    try testing.expect(compute(12) == 2);
    try testing.expect(compute(14) == 2);
    try testing.expect(compute(1969) == 654);
    try testing.expect(compute(100756) == 33583);
}
test "compute rocket fuel p2" {
    try testing.expect(computep2(14, 0) == 2);
    try testing.expect(computep2(1969, 0) == 966);
    try testing.expect(computep2(100756, 0) == 50346);
}
