namespace geometry_meshfix;

import std;
import .internal.geometry_meshfix_core;

struct TriMesh {
    n: i64     = 0,
    a: i64[16] = [0; 16],
    b: i64[16] = [0; 16],
    c: i64[16] = [0; 16],
}

struct RepairReport {
    ok:                 bool = false,
    rc:                 i64  = 0,
    kept_faces:         i64  = 0,
    removed_degenerate: i64  = 0,
    flipped_faces:      i64  = 0,
}

inline fn meshfix_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_mesh"; }
    return "all_faces_degenerate";
}

inline fn repair_mesh(m: TriMesh&) -> RepairReport {
    if m.n <= 0 || m.n > 16 {
        return RepairReport { ok: false, rc: 1, .. };
    }
    var kept:    i64 = 0;
    var removed: i64 = 0;
    var flipped: i64 = 0;
    let n = m.n;
    for i in 0..n {
        let ii = i & 15;
        let va = m.a[ii];
        let vb = m.b[ii];
        let vc = m.c[ii];
        if geometry_meshfix_core::is_degenerate_tri(va, vb, vc) {
            removed += 1;
        } else {
            // Canonicalize cyclic winding so smallest index is first, flip if b > c
            var na = va; var nb = vb; var nc = vc;
            if nb > nc {
                let tmp = nb; nb = nc; nc = tmp;
                flipped += 1;
            }
            let ki = kept & 15; m.a[ki] = na; m.b[ki] = nb; m.c[ki] = nc;
            kept += 1;
        }
    }
    m.n = kept;
    if kept == 0 {
        return RepairReport { ok: false, rc: 2, kept_faces: 0, removed_degenerate: removed, flipped_faces: 0 };
    }
    return RepairReport { ok: true, rc: 0, kept_faces: kept, removed_degenerate: removed, flipped_faces: flipped };
}
