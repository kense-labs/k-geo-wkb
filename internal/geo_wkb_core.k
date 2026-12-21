namespace geo_wkb_core;

import std;

inline fn read_u32(buf: const u8[:], off: i64, le: bool) -> i64 {
    let i1 = off + 1; let i2 = off + 2; let i3 = off + 3;
    let b0: i64 = if off >= 0 && off < buf.len { buf[off] } else { 0 };
    let b1: i64 = if i1 >= 0 && i1 < buf.len { buf[i1] } else { 0 };
    let b2: i64 = if i2 >= 0 && i2 < buf.len { buf[i2] } else { 0 };
    let b3: i64 = if i3 >= 0 && i3 < buf.len { buf[i3] } else { 0 };
    if le {
        return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24);
    }
    return b3 | (b2 << 8) | (b1 << 16) | (b0 << 24);
}

inline fn read_i32_signed(buf: const u8[:], off: i64, le: bool) -> i64 {
    let u = read_u32(buf, off, le);
    if u >= 2147483648 { return u - 4294967296; }
    return u;
}
