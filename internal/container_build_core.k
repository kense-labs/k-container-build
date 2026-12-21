namespace container_build_core;

import std;

inline fn has_dotdot(p: const u8[:]) -> bool {
    var i: i64 = 0;
    while i + 3 < p.len {
        if p[i] == 47 && p[i + 1] == 46 && p[i + 2] == 46 && p[i + 3] == 47 { return true; }
        i += 1;
    }
    return false;
}

inline fn is_safe_rel_path(p: const u8[:]) -> bool {
    if p.len == 0 || p[0] == 47 { return false; }
    if p == ".." || starts_with(p, "../") || ends_with(p, "/..") || has_dotdot(p) {
        return false;
    }
    return true;
}
