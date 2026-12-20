import std;
import geo_wkb from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let orders: const u8[4] = [0, 1, 2, 255];
    let gtypes: const u8[4] = [1, 2, 3, 0];
    for oi in 0..4 {
        for gi in 0..4 {
            var buf: u8[25] = [0; 25];
            buf[0] = orders[oi];
            if orders[oi] == 1 {
                buf[1] = gtypes[gi];
                buf[5] = 2;
            } else {
                buf[4] = gtypes[gi];
                buf[8] = 2;
            }
            let r = geo_wkb::decode_geometry(buf[..]);
            let exp = (orders[oi] == 0 || orders[oi] == 1) && (gtypes[gi] == 1 || gtypes[gi] == 2);
            let post = if exp { r.rc == 0 && r.geom_type == (gtypes[gi] as i64) } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
    let short_buf: const u8[4] = [1, 1, 0, 0];
    let rs = geo_wkb::decode_geometry(short_buf[..]);
    law(idx, false, rs.ok, rs.rc == 1);
    idx += 1;
    var bad_bo: u8[13] = [255, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0];
    let rbo = geo_wkb::decode_geometry(bad_bo[..]);
    law(idx, false, rbo.ok, rbo.rc == 2);
}
