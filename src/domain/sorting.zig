const std = @import("std");

pub fn stdSort(comptime T: type, items: []T, context: anytype, comptime comparator: fn (@TypeOf(context), lhs: T, rhs: T) bool) void {
    std.mem.sort(T, items, {}, comparator);
}

pub fn insertionSort(comptime T: type, items: []T, context: anytype, comptime comparator: fn (@TypeOf(context), lhs: T, rhs: T) bool) void {
    for (1..items.len) |i| {
        const tmp = items[i];
        var j = i - 1;
        if (comparator(context, tmp, items[j])) {
            items[i] = items[j];
            while (j > 0 and comparator(context, tmp, items[j - 1])) : (j -= 1) {
                items[j] = items[j - 1];
            }
            items[j] = tmp;
        }
    }
}

pub fn insertionSortUsingPointer(comptime T: type, items: []T, context: anytype, comptime comparator: fn (@TypeOf(context), lhs: T, rhs: T) bool) void {
    const s = items.ptr;
    const t = s + items.len;
    var p = s + 1;
    while (@intFromPtr(p) < @intFromPtr(t)) : (p += 1) {
        const tmp = p[0];
        var q = p - 1;
        if (comparator(context, tmp, q[0])) {
            p[0] = q[0];
            while (@intFromPtr(q) > @intFromPtr(s) and comparator(context, tmp, (q - 1)[0])) : (q -= 1) {
                q[0] = (q - 1)[0];
            }
            q[0] = tmp;
        }
    }
}

test "basic sort functionality" {
    var items = [_]i32{ 3, 7 };
    stdSort(i32, &items, {}, std.sort.asc(i32));
    try std.testing.expect(items[0] == 3);
}
