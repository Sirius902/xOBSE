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

    lib.root_module.addIncludePath(b.path("."));
    lib.root_module.addIncludePath(b.path("obse"));

    const c_flags = [_][]const u8{
        "-DWIN32",
        "-DNDEBUG",
        "-D_WINDOWS",
        "-D_USRDLL",
        "-DOBLIVION_VERSION=0x010201A0",
        "-DOBLIVION",
    };

    const cxx_flags = c_flags ++ [_][]const u8{
        "-std=c++20",
        "-include",
        "obse/obse_common/obse_prefix.h",
        "-include",
        "obse/StdAfx.h",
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
        .flags = &cxx_flags,
        .language = .cpp,
    });

    b.installArtifact(lib);
}
