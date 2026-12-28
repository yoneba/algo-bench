const std = @import("std");

pub fn stdSort(comptime T: type, items: []T, context: anytype, comptime comparator: fn (@TypeOf(context), lhs: T, rhs: T) bool) void {
    std.mem.sort(T, items, {}, comparator);
}

pub fn insertionSort(comptime T: type, items: []T, context: anytype, comptime comparator: fn (@TypeOf(context), lhs: T, rhs: T) bool) void {
    const s = items.ptr;
    const t = s + items.len;
    var p = s + 1;
    while (@intFromPtr(p) < @intFromPtr(t)) : (p += 1) {
        const tmp = p[0];
        var q = p - 1;
        if (comparator(context, tmp, q[0])) {
            p[0] = q[0];
            while (q != s and comparator(context, tmp, (q - 1)[0])) : (q -= 1) {
                q[0] = (q - 1)[0];
            }
            q[0] = tmp;
        }
    }
}

pub fn selectionSort(comptime T: type, items: []T, context: anytype, comptime comparator: fn (@TypeOf(context), lhs: T, rhs: T) bool) void {
    var s = items.ptr;
    const t = s + items.len;
    while (@intFromPtr(s + 1) < @intFromPtr(t)) : (s += 1) {
        var tmp = s[0];
        var p = s;
        var q = p + 1;
        while (q != t) : (q += 1) {
            if (comparator(context, q[0], tmp)) {
                tmp = q[0];
                p = q;
            }
        }
        p[0] = s[0];
        s[0] = tmp;
    }
}

pub fn bubbleSort(comptime T: type, items: []T, context: anytype, comptime comparator: fn (@TypeOf(context), lhs: T, rhs: T) bool) void {
    const s = items.ptr;
    var t = s + items.len - 1;
    while (@intFromPtr(s) < @intFromPtr(t)) {
        var p = s - 1;
        var q = s;
        while (q != t) : (q += 1) {
            const tmp = q[0];
            if (comparator(context, q[1], tmp)) {
                q[0] = q[1];
                q[1] = tmp;
                p = q;
            }
        }
        t = p;
    }
}

test "empty array" {
    var items: [0]i32 = undefined;
    stdSort(i32, &items, {}, std.sort.asc(i32));
    try std.testing.expectEqual(0, items.len);
    insertionSort(i32, &items, {}, std.sort.asc(i32));
    try std.testing.expectEqual(0, items.len);
    selectionSort(i32, &items, {}, std.sort.asc(i32));
    try std.testing.expectEqual(0, items.len);
    bubbleSort(i32, &items, {}, std.sort.asc(i32));
    try std.testing.expectEqual(0, items.len);
}

test "single element array" {
    var items = [_]i32{42};
    stdSort(i32, &items, {}, std.sort.asc(i32));
    try std.testing.expectEqual(42, items[0]);
    insertionSort(i32, &items, {}, std.sort.asc(i32));
    try std.testing.expectEqual(42, items[0]);
    selectionSort(i32, &items, {}, std.sort.asc(i32));
    try std.testing.expectEqual(42, items[0]);
    bubbleSort(i32, &items, {}, std.sort.asc(i32));
    try std.testing.expectEqual(42, items[0]);
}

test "basic sort functionality" {
    const original_items = [_]f64{ 2, 700, 1e-10, -0.5, 4e+2, -1, -2.5e-3, 10, 3.14, 1.5e+3 };
    const sorted_items = [_]f64{ -1, -0.5, -2.5e-3, 1e-10, 2, 3.14, 10, 4e+2, 700, 1.5e+3 };
    var items: @TypeOf(original_items) = undefined;
    @memcpy(&items, &original_items);
    stdSort(f64, &items, {}, std.sort.asc(f64));
    try std.testing.expectEqual(sorted_items, items);
    @memcpy(&items, &original_items);
    insertionSort(f64, &items, {}, std.sort.asc(f64));
    try std.testing.expectEqual(sorted_items, items);
    @memcpy(&items, &original_items);
    selectionSort(f64, &items, {}, std.sort.asc(f64));
    try std.testing.expectEqual(sorted_items, items);
    @memcpy(&items, &original_items);
    bubbleSort(f64, &items, {}, std.sort.asc(f64));
    try std.testing.expectEqual(sorted_items, items);
}
