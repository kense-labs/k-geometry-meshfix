namespace geometry_meshfix_core;

import std;

inline fn is_degenerate_tri(v0: i64, v1: i64, v2: i64) -> bool {
    return v0 == v1 || v1 == v2 || v0 == v2 || v0 < 0 || v1 < 0 || v2 < 0;
}
