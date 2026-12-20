import std;
import container_build from "..";

fn main() {
    var ctx = container_build::BuildContext { max_bytes: 500, .. };
    let r1 = container_build::pack_context(ctx, "src/main.k", 200, false);
    assert(r1.ok && r1.included && r1.total_bytes == 200);
    let r2 = container_build::pack_context(ctx, ".git/HEAD", 100, true);
    assert(r2.ok && !r2.included && ctx.ignored_count == 1 && ctx.total_bytes == 200);

    let e1 = container_build::pack_context(ctx, "../secret", 10, false);
    assert(!e1.ok && e1.rc == 1);
    assert(container_build::build_diagnostic(e1.rc) == "unsafe_context_path");

    let e2 = container_build::pack_context(ctx, "big.bin", 400, false);
    assert(!e2.ok && e2.rc == 3);
    assert(container_build::build_diagnostic(2) == "negative_file_size");
    assert(container_build::build_diagnostic(3) == "context_size_limit_exceeded");
    assert(container_build::build_diagnostic(99) == "unknown_error");
    let e_neg = container_build::pack_context(ctx, "src/a.k", -1, false);
    assert(!e_neg.ok && e_neg.rc == 2);
    print("E2E OK");
}
