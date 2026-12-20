import std;
import geometry_meshfix from "..";

fn main() {
    var m = geometry_meshfix::TriMesh { n: 3, .. };
    m.a[0] = 0; m.b[0] = 2; m.c[0] = 1; // needs flip
    m.a[1] = 1; m.b[1] = 1; m.c[1] = 2; // degenerate
    m.a[2] = 0; m.b[2] = 1; m.c[2] = 3; // valid
    let r = geometry_meshfix::repair_mesh(m);
    assert(r.ok && r.kept_faces == 2 && r.removed_degenerate == 1 && r.flipped_faces == 1);

    var deg = geometry_meshfix::TriMesh { n: 1, .. };
    deg.a[0] = 2; deg.b[0] = 2; deg.c[0] = 2;
    let bad = geometry_meshfix::repair_mesh(deg);
    assert(!bad.ok && bad.rc == 2);
    assert(geometry_meshfix::meshfix_diagnostic(bad.rc) == "all_faces_degenerate");

    var empty_m = geometry_meshfix::TriMesh { n: 0, .. };
    let b1 = geometry_meshfix::repair_mesh(empty_m);
    assert(!b1.ok && b1.rc == 1);
    assert(geometry_meshfix::meshfix_diagnostic(0) == "ok");
    assert(geometry_meshfix::meshfix_diagnostic(1) == "empty_mesh");
    print("E2E OK");
}
