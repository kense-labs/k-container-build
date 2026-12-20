import std;
import container_build from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pi in 0..4 {
        for ign_i in 0..2 {
            for sz_i in 0..4 {
                var ctx = container_build::BuildContext { max_bytes: 100, file_count: 1, ignored_count: 0, total_bytes: 60 };
                let path = if pi == 0 { "app/bin" } else if pi == 1 { "/etc/passwd" } else if pi == 2 { "../escape" } else { "" };
                let sz = if sz_i == 0 { -1 } else if sz_i == 1 { 20 } else if sz_i == 2 { 40 } else { 50 };
                let ign = ign_i == 1;
                let exp = pi == 0 && sz >= 0 && (ign || 60 + sz <= 100);
                let r = container_build::pack_context(ctx, path, sz, ign);
                let post = if exp {
                    r.rc == 0 && r.included == !ign && ctx.total_bytes == (if ign { 60 } else { 60 + sz })
                } else {
                    r.rc > 0 && ctx.total_bytes == 60
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
