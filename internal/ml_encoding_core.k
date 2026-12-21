namespace ml_encoding_core;

import std;

inline fn onehot_sum(v: const i64[:], k: i64) -> i64 {
    let lim = if k < v.len { k } else { v.len };
    var s: i64 = 0;
    for i in 0..lim { s += v[i]; }
    return s;
}
