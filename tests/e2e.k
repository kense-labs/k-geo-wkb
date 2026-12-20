import std;
import geo_wkb from "..";

fn main() {
    let le_pt: const u8[13] = [1, 1, 0, 0, 0, 100, 0, 0, 0, 50, 0, 0, 0];
    let r = geo_wkb::decode_geometry(le_pt[..]);
    assert(r.ok && r.geom_type == 1 && r.x0 == 100 && r.y0 == 50);

    let bad_ord: const u8[13] = [2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    let b = geo_wkb::decode_geometry(bad_ord[..]);
    assert(!b.ok && b.rc == 2);
    assert(geo_wkb::wkb_diagnostic(b.rc) == "invalid_byte_order");

    let be_pt: const u8[13] = [0, 0, 0, 0, 1, 0, 0, 0, 10, 0, 0, 0, 20];
    let r2 = geo_wkb::decode_geometry(be_pt[..]);
    assert(r2.ok && r2.x0 == 10 && r2.y0 == 20);
    print("E2E OK");
}
