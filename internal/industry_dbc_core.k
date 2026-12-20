namespace industry_dbc_core;

import std;

fn extract_le_bits(frame: const u8[:], start_bit: i64, bit_len: i64) -> i64 {
    var acc: i64 = 0;
    for i in 0..bit_len {
        let bit_pos = start_bit + i;
        let byte_idx = bit_pos / 8;
        let bit_in_byte = bit_pos % 8;
        let bit_val = ((frame[byte_idx] as i64) >> bit_in_byte) & 1;
        acc += bit_val << i;
    }
    return acc;
}
