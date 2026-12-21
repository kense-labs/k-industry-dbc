namespace industry_dbc_core;

import std;

inline fn extract_le_bits(frame: const u8[:], start_bit: i64, bit_len: i64) -> i64 {
    var acc: i64 = 0;
    for i in 0..bit_len {
        let bit_pos = start_bit + i;
        let byte_idx = bit_pos >> 3;
        let bit_in_byte = bit_pos & 7;
        let b: i64 = if byte_idx >= 0 && byte_idx < frame.len { frame[byte_idx] } else { 0 };
        let bit_val = (b >> bit_in_byte) & 1;
        acc += bit_val << i;
    }
    return acc;
}
