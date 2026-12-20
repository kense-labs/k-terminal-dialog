import std;
import terminal_dialog from "..";

fn main() {
    let r = terminal_dialog::show_dialog(80, 24, 40, 10);
    assert(r.ok && r.x == 20 && r.y == 7 && r.inner_w == 38 && r.inner_h == 8);

    let big = terminal_dialog::show_dialog(30, 10, 40, 8);
    assert(!big.ok && big.rc == 2);
    assert(terminal_dialog::dialog_diagnostic(big.rc) == "dialog_exceeds_terminal");

    let small = terminal_dialog::show_dialog(20, 10, 2, 3);
    assert(!small.ok && small.rc == 1);
    assert(terminal_dialog::dialog_diagnostic(0) == "ok");
    assert(terminal_dialog::dialog_diagnostic(1) == "invalid_dialog_size");
    assert(terminal_dialog::dialog_diagnostic(2) == "dialog_exceeds_terminal");
    assert(terminal_dialog::dialog_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
