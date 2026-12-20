import std;
import ml_encoding from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cat in -1..5 {
        for allow_u in 0..2 {
            var res = ml_encoding::encode_category(cat, 3, allow_u == 1);
            let expected = (cat >= 0 && cat < 3) || allow_u == 1;
            let post = if expected {
                res.rc == 0 && ml_encoding::sum_bits(res) == 1 && res.bits[res.active_idx] == 1
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
