import std;
import ml_encoding from "..";

fn main() {
    var r = ml_encoding::encode_category(2, 4, false);
    assert(r.ok && r.width == 4 && r.active_idx == 2 && r.bits[2] == 1 && ml_encoding::sum_bits(r) == 1);

    let bad = ml_encoding::encode_category(4, 4, false);
    assert(!bad.ok && bad.rc == 2);
    assert(ml_encoding::encoding_diagnostic(bad.rc) == "unknown category rejected in strict mode");

    var unk = ml_encoding::encode_category(99, 4, true);
    assert(unk.ok && unk.width == 5 && unk.active_idx == 4 && ml_encoding::sum_bits(unk) == 1);

    let b1 = ml_encoding::encode_category(0, 0, false);
    assert(!b1.ok && b1.rc == 1);
    assert(ml_encoding::encoding_diagnostic(0) == "ok");
    assert(ml_encoding::encoding_diagnostic(1) == "invalid num_classes (1..15)");
    print("E2E OK");
}
