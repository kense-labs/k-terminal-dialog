import std;
import terminal_dialog from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tw_i in 0..3 {
        for dw_i in 0..4 {
            for dh_i in 0..4 {
                let tw = if tw_i == 0 { 0 } else if tw_i == 1 { 20 } else { 60 };
                let dw = if dw_i == 0 { 2 } else if dw_i == 1 { 10 } else if dw_i == 2 { 20 } else { 40 };
                let dh = if dh_i == 0 { 2 } else if dh_i == 1 { 4 } else if dh_i == 2 { 10 } else { 20 };
                let exp = tw > 0 && dw >= 4 && dh >= 3 && dw <= tw && dh <= 16;
                let r = terminal_dialog::show_dialog(tw, 16, dw, dh);
                let post = if exp {
                    r.rc == 0 && r.x == (tw - dw) / 2 && r.y == (16 - dh) / 2 && r.inner_w == dw - 2 && r.inner_h == dh - 2
                } else {
                    r.rc > 0 && r.inner_w == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
