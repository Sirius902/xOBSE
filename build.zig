const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{
        .default_target = .{
            .os_tag = .windows,
            .cpu_arch = .x86,
        },
    });
    const optimize = b.standardOptimizeOption(.{});

    const lib = b.addLibrary(.{
        .name = "obse_plugin_example",
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libcpp = true,
        }),
        .linkage = .dynamic,
    });

    lib.root_module.addCSourceFiles(.{
        .root = b.path("obse_plugin_example"),
        .files = &.{"dllmain.c"},
        .flags = &.{},
        .language = .c,
    });

    lib.root_module.addCSourceFiles(.{
        .root = b.path("obse_plugin_example"),
        .files = &.{"main.cpp"},
        .flags = &.{},
        .language = .cpp,
    });

    b.installArtifact(lib);
}
