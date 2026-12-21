namespace geo_wkb;

import std;
import .internal.geo_wkb_core;

struct WkbResult {
    ok:          bool = false,
    rc:          i64  = 0,
    geom_type:   i64  = 0,
    point_count: i64  = 0,
    x0:          i64  = 0,
    y0:          i64  = 0,
}

inline fn wkb_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_wkb_header"; }
    if rc == 2 { return "invalid_byte_order"; }
    if rc == 3 { return "unsupported_geometry_type"; }
    if rc == 4 { return "truncated_coordinate_payload"; }
    return "coordinate_out_of_range";
}

inline fn decode_geometry(buf: const u8[:]) -> WkbResult {
    if buf.len < 5 {
        return WkbResult { ok: false, rc: 1, .. };
    }
    let byte_order = buf[0] as i64;
    if byte_order != 0 && byte_order != 1 {
        return WkbResult { ok: false, rc: 2, .. };
    }
    let le = byte_order == 1;
    let gtype = geo_wkb_core::read_u32(buf, 1, le);
    if gtype == 1 {
        if buf.len < 13 { return WkbResult { ok: false, rc: 4, .. }; }
        let x = geo_wkb_core::read_i32_signed(buf, 5, le);
        let y = geo_wkb_core::read_i32_signed(buf, 9, le);
        if x < -180000 || x > 180000 || y < -90000 || y > 90000 {
            return WkbResult { ok: false, rc: 5, .. };
        }
        return WkbResult { ok: true, rc: 0, geom_type: 1, point_count: 1, x0: x, y0: y };
    }
    if gtype == 2 {
        if buf.len < 9 { return WkbResult { ok: false, rc: 4, .. }; }
        let n = geo_wkb_core::read_u32(buf, 5, le);
        if n < 2 || n > 64 || buf.len < 9 + n * 8 {
            return WkbResult { ok: false, rc: 4, .. };
        }
        let x0 = geo_wkb_core::read_i32_signed(buf, 9, le);
        let y0 = geo_wkb_core::read_i32_signed(buf, 13, le);
        for i in 0..n {
            let xi = geo_wkb_core::read_i32_signed(buf, 9 + i * 8, le);
            let yi = geo_wkb_core::read_i32_signed(buf, 13 + i * 8, le);
            if xi < -180000 || xi > 180000 || yi < -90000 || yi > 90000 {
                return WkbResult { ok: false, rc: 5, .. };
            }
        }
        return WkbResult { ok: true, rc: 0, geom_type: 2, point_count: n, x0: x0, y0: y0 };
    }
    return WkbResult { ok: false, rc: 3, .. };
}
