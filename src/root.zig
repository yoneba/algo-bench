//! By convention, root.zig is the root source file when making a package.
const std = @import("std");
const Io = std.Io;
const benchmark = @import("app/benchmark.zig").benchmark;

/// This is a documentation comment to explain the `printAnotherMessage` function below.
///
/// Accepting an `Io.Writer` instance is a handy way to write reusable code.
pub fn printAnotherMessage(io: std.Io, writer: *Io.Writer) Io.Writer.Error!void {
    var seed: u64 = undefined;
    io.random(std.mem.asBytes(&seed));
    var prng = std.Random.DefaultPrng.init(seed);
    const random = prng.random();
    var original: [30000]u32 = undefined;
    for (&original) |*ptr| {
        ptr.* = random.int(u32);
    }
    var items: @TypeOf(original) = undefined;
    @memcpy(&items, &original);
    const std_elapsed = benchmark(u32, &items, {}, std.sort.asc(u32), .std, io);
    try writer.print("The first 10 elements of std-sorted array: {any}\n", .{items[0..10]});
    try writer.print("std-sort: {} ms\n", .{std_elapsed.toMilliseconds()});
    @memcpy(&items, &original);
    const insertion_elapsed = benchmark(u32, &items, {}, std.sort.asc(u32), .insertion, io);
    try writer.print("The first 10 elements of insertion-sorted array: {any}\n", .{items[0..10]});
    try writer.print("insertion-sort: {} ms\n", .{insertion_elapsed.toMilliseconds()});
    @memcpy(&items, &original);
    const selection_elapsed = benchmark(u32, &items, {}, std.sort.asc(u32), .selection, io);
    try writer.print("The first 10 elements of selection-sorted array: {any}\n", .{items[0..10]});
    try writer.print("selection-sort: {} ms\n", .{selection_elapsed.toMilliseconds()});
    @memcpy(&items, &original);
    const bubble_elapsed = benchmark(u32, &items, {}, std.sort.asc(u32), .bubble, io);
    try writer.print("The first 10 elements of bubble-sorted array: {any}\n", .{items[0..10]});
    try writer.print("bubble-sort: {} ms\n", .{bubble_elapsed.toMilliseconds()});
}
