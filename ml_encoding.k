namespace ml_encoding;

import std;
import .internal.ml_encoding_core;

struct OneHotVec {
    ok:         bool    = false,
    rc:         i64     = 0,
    width:      i64     = 0,
    active_idx: i64     = -1,
    bits:       i64[16] = [0; 16],
}

inline fn encoding_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid num_classes (1..15)"; }
    return "unknown category rejected in strict mode";
}

inline fn encode_category(cat: i64, num_classes: i64, allow_unknown: bool) -> OneHotVec {
    if num_classes < 1 || num_classes > 15 {
        return OneHotVec { ok: false, rc: 1, .. };
    }
    let width = if allow_unknown { num_classes + 1 } else { num_classes };
    var out = OneHotVec { ok: true, rc: 0, width: width, .. };
    if cat < 0 || cat >= num_classes {
        if !allow_unknown {
            return OneHotVec { ok: false, rc: 2, .. };
        }
        out.bits[num_classes] = 1;
        out.active_idx = num_classes;
        return out;
    }
    out.bits[cat] = 1;
    out.active_idx = cat;
    return out;
}

inline fn sum_bits(v: OneHotVec&) -> i64 {
    return ml_encoding_core::onehot_sum(v.bits[..], v.width);
}
