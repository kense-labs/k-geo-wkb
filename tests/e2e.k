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

    let trunc_hdr: const u8[4] = [1, 1, 0, 0];
    let b1 = geo_wkb::decode_geometry(trunc_hdr[..]);
    assert(!b1.ok && b1.rc == 1);
    let oob_pt: const u8[13] = [1, 1, 0, 0, 0, 64, 13, 3, 0, 0, 0, 0, 0];
    let b5a = geo_wkb::decode_geometry(oob_pt[..]);
    assert(!b5a.ok && b5a.rc == 5);
    let ls_short: const u8[5] = [1, 2, 0, 0, 0];
    let b4a = geo_wkb::decode_geometry(ls_short[..]);
    assert(!b4a.ok && b4a.rc == 4);
    let ls_n1: const u8[9] = [1, 2, 0, 0, 0, 1, 0, 0, 0];
    let b4b = geo_wkb::decode_geometry(ls_n1[..]);
    assert(!b4b.ok && b4b.rc == 4);
    let ls_ok: const u8[25] = [1, 2, 0, 0, 0, 2, 0, 0, 0, 10, 0, 0, 0, 20, 0, 0, 0, 30, 0, 0, 0, 40, 0, 0, 0];
    let rls = geo_wkb::decode_geometry(ls_ok[..]);
    assert(rls.ok && rls.geom_type == 2 && rls.point_count == 2 && rls.x0 == 10 && rls.y0 == 20);
    let ls_oob: const u8[25] = [1, 2, 0, 0, 0, 2, 0, 0, 0, 10, 0, 0, 0, 20, 0, 0, 0, 64, 13, 3, 0, 40, 0, 0, 0];
    let b5b = geo_wkb::decode_geometry(ls_oob[..]);
    assert(!b5b.ok && b5b.rc == 5);
    let unk_t: const u8[5] = [1, 9, 0, 0, 0];
    let b3 = geo_wkb::decode_geometry(unk_t[..]);
    assert(!b3.ok && b3.rc == 3);
    assert(geo_wkb::wkb_diagnostic(0) == "ok");
    assert(geo_wkb::wkb_diagnostic(1) == "truncated_wkb_header");
    assert(geo_wkb::wkb_diagnostic(3) == "unsupported_geometry_type");
    assert(geo_wkb::wkb_diagnostic(4) == "truncated_coordinate_payload");
    assert(geo_wkb::wkb_diagnostic(5) == "coordinate_out_of_range");
    print("E2E OK");
}
