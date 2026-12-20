import std;
import industry_dbc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let starts: const i64[2] = [0, 60];
    let scales: const i64[2] = [0, 2];
    let offs:   const i64[4] = [-40, 0, 10, 50];
    let frame:  const u8[8]  = [25, 0, 0, 0, 0, 0, 0, 0];
    for si in 0..2 {
        for ki in 0..2 {
            for oi in 0..4 {
                let exp = starts[si] + 8 <= 64 && scales[ki] > 0;
                let r = industry_dbc::read_signal(frame[..], starts[si], 8, scales[ki], offs[oi]);
                let post = if exp { r.rc == 0 && r.raw == 25 && r.physical == 25 * scales[ki] + offs[oi] } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
