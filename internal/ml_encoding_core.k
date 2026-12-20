namespace ml_encoding_core;

import std;

fn onehot_sum(v: const i64[:], k: i64) -> i64 {
    var s: i64 = 0;
    for i in 0..k { s += v[i]; }
    return s;
}
