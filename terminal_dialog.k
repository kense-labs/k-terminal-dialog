namespace terminal_dialog;

import std;
import .internal.terminal_dialog_core;

struct DialogBox {
    ok:      bool = false,
    rc:      i64  = 0,
    x:       i64  = 0,
    y:       i64  = 0,
    inner_w: i64  = 0,
    inner_h: i64  = 0,
}

inline fn dialog_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_dialog_size"; }
    if rc == 2 { return "dialog_exceeds_terminal"; }
    return "unknown_error";
}

inline fn show_dialog(term_w: i64, term_h: i64, dlg_w: i64, dlg_h: i64) -> DialogBox {
    if term_w <= 0 || term_h <= 0 || dlg_w < 4 || dlg_h < 3 {
        return DialogBox { ok: false, rc: 1, .. };
    }
    if dlg_w > term_w || dlg_h > term_h {
        return DialogBox { ok: false, rc: 2, .. };
    }
    let x = terminal_dialog_core::center_pos(term_w, dlg_w);
    let y = terminal_dialog_core::center_pos(term_h, dlg_h);
    return DialogBox { ok: true, rc: 0, x: x, y: y, inner_w: dlg_w - 2, inner_h: dlg_h - 2 };
}
