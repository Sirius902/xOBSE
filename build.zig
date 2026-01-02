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

    lib.root_module.addIncludePath(b.path("obse"));

    const c_flags = [_][]const u8{
        "-DWIN32",
        "-DNDEBUG",
        "-D_WINDOWS",
        "-D_USRDLL",
        "-DOBLIVION_VERSION=0x010201A0",
        "-DOBLIVION",
        "-include",
        "obse/obse_common/obse_prefix.h",
    };

    lib.root_module.addCSourceFiles(.{
        .root = b.path("obse_plugin_example"),
        .files = &.{"dllmain.c"},
        .flags = &c_flags,
        .language = .c,
    });

    lib.root_module.addCSourceFiles(.{
        .root = b.path("obse_plugin_example"),
        .files = &.{"main.cpp"},
        .flags = &c_flags,
        .language = .cpp,
    });

    b.installArtifact(lib);
}
