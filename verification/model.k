import std;
import geometry_meshfix from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let b0s: const i64[4] = [0, 1, 2, 3];
    let c0s: const i64[4] = [0, 1, 2, 3];
    for bi in 0..4 {
        for ci in 0..4 {
            var m = geometry_meshfix::TriMesh { n: 1, .. };
            m.a[0] = 0; m.b[0] = b0s[bi]; m.c[0] = c0s[ci];
            let exp = b0s[bi] != 0 && c0s[ci] != 0 && b0s[bi] != c0s[ci];
            let r = geometry_meshfix::repair_mesh(m);
            let post = if exp {
                r.rc == 0 && r.kept_faces == 1 && r.removed_degenerate == 0 && m.b[0] < m.c[0]
            } else {
                r.rc == 2 && r.kept_faces == 0 && r.removed_degenerate == 1
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
