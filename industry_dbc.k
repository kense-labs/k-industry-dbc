namespace industry_dbc;

import std;
import .internal.industry_dbc_core;

struct SignalValue {
    ok:       bool = false,
    rc:       i64  = 0,
    raw:      i64  = 0,
    physical: i64  = 0,
}

inline fn dbc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "signal_bit_range_out_of_frame"; }
    return "invalid_signal_scale";
}

inline fn read_signal(frame: const u8[:], start_bit: i64, bit_len: i64, scale: i64, offset: i64) -> SignalValue {
    if start_bit < 0 || bit_len < 1 || bit_len > 16 || start_bit + bit_len > frame.len * 8 {
        return SignalValue { ok: false, rc: 1, .. };
    }
    if scale <= 0 {
        return SignalValue { ok: false, rc: 2, .. };
    }
    let raw = industry_dbc_core::extract_le_bits(frame, start_bit, bit_len);
    let phys = raw * scale + offset;
    return SignalValue { ok: true, rc: 0, raw: raw, physical: phys };
}
