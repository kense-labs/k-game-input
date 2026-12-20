import std;
import game_input from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let raws: i64[4] = [-1200, 200, 600, 1000];
    let dzs:  i64[2] = [200, 1000];
    for ri in 0..4 {
        for di in 0..2 {
            let raw = raws[ri];
            let dz = dzs[di];
            var a = game_input::AxisInput { raw_axis: raw, deadzone: dz };
            let res = game_input::map_action(a);
            let exp = (raw >= -1000 && raw <= 1000) && (dz < 1000);
            let exp_tr = abs(raw) > dz;
            let post = if exp {
                res.rc == 0 && res.triggered == exp_tr && res.value >= -1000 && res.value <= 1000
            } else {
                res.rc > 0 && !res.triggered
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
