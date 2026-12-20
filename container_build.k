namespace container_build;

import std;
import .internal.container_build_core;

struct BuildContext {
    max_bytes:     i64 = 1024,
    file_count:    i64 = 0,
    ignored_count: i64 = 0,
    total_bytes:   i64 = 0,
}

struct PackResult {
    ok:          bool = false,
    rc:          i64  = 0,
    included:    bool = false,
    total_bytes: i64  = 0,
}

fn build_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsafe_context_path"; }
    if rc == 2 { return "negative_file_size"; }
    if rc == 3 { return "context_size_limit_exceeded"; }
    return "unknown_error";
}

fn pack_context(ctx: BuildContext&, path: const u8[:], size: i64, ignored: bool) -> PackResult {
    if !container_build_core::is_safe_rel_path(path) {
        return PackResult { ok: false, rc: 1, included: false, total_bytes: ctx.total_bytes };
    }
    if size < 0 || ctx.max_bytes <= 0 {
        return PackResult { ok: false, rc: 2, included: false, total_bytes: ctx.total_bytes };
    }
    if ignored {
        ctx.ignored_count += 1;
        return PackResult { ok: true, rc: 0, included: false, total_bytes: ctx.total_bytes };
    }
    if ctx.total_bytes + size > ctx.max_bytes {
        return PackResult { ok: false, rc: 3, included: false, total_bytes: ctx.total_bytes };
    }
    ctx.file_count += 1;
    ctx.total_bytes += size;
    return PackResult { ok: true, rc: 0, included: true, total_bytes: ctx.total_bytes };
}
