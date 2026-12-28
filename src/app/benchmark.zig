const std = @import("std");
const Sorting = @import("../domain/sorting.zig");

pub const SortingAlgorithm = union(enum) {
    std,
    insertion,
    selection,
    bubble,
};

pub fn benchmark(comptime T: type, items: []T, context: anytype, comptime comparator: fn (@TypeOf(context), lhs: T, rhs: T) bool, algorithm: SortingAlgorithm, io: std.Io) std.Io.Duration {
    const start = std.Io.Clock.awake.now(io);
    switch (algorithm) {
        .std => Sorting.stdSort(T, items, context, comparator),
        .insertion => Sorting.insertionSort(T, items, context, comparator),
        .selection => Sorting.selectionSort(T, items, context, comparator),
        .bubble => Sorting.bubbleSort(T, items, context, comparator),
    }
    const elapsed = start.untilNow(io, .awake);
    return elapsed;
}
