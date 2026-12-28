const std = @import("std");
const Sorting = @import("../domain/sorting.zig");

pub const SortingAlgorithm = union(enum) {
    std,
    insertion: union(enum) {
        slice,
        pointer,
    },
};

pub fn benchmark(comptime T: type, items: []T, context: anytype, comptime comparator: fn (@TypeOf(context), lhs: T, rhs: T) bool, algorithm: SortingAlgorithm, io: std.Io) std.Io.Duration {
    const start = std.Io.Clock.awake.now(io);
    switch (algorithm) {
        .std => Sorting.stdSort(T, items, context, comparator),
        .insertion => |access_method| {
            switch (access_method) {
                .slice => Sorting.insertionSort(T, items, context, comparator),
                .pointer => Sorting.insertionSortUsingPointer(T, items, context, comparator),
            }
        },
    }
    const elapsed = start.untilNow(io, .awake);
    return elapsed;
}
