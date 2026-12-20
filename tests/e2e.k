import std;
import industry_dbc from "..";

fn main() {
    let frame: const u8[8] = [100, 0, 0, 0, 0, 0, 0, 0];
    let s = industry_dbc::read_signal(frame[..], 0, 8, 2, -40);
    assert(s.ok && s.raw == 100 && s.physical == 160);

    let bad = industry_dbc::read_signal(frame[..], 60, 8, 1, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(industry_dbc::dbc_diagnostic(bad.rc) == "signal_bit_range_out_of_frame");
    print("E2E OK");
}
