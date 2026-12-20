import std;
import game_input from "..";

fn main() {
    var a = game_input::AxisInput { raw_axis: 600, deadzone: 200 };
    let r = game_input::map_action(a);
    assert(r.ok && r.triggered && r.value == 500);

    var dz = game_input::AxisInput { raw_axis: 200, deadzone: 200 };
    let r2 = game_input::map_action(dz);
    assert(r2.ok && !r2.triggered && r2.value == 0);

    var bad = game_input::AxisInput { raw_axis: 1200, deadzone: 200 };
    let e = game_input::map_action(bad);
    assert(!e.ok && e.rc == 1);
    assert(game_input::input_diagnostic(e.rc) == "axis_out_of_range");
    assert(game_input::input_diagnostic(0) == "ok");
    assert(game_input::input_diagnostic(1) == "axis_out_of_range");
    assert(game_input::input_diagnostic(2) == "invalid_deadzone");
    assert(game_input::input_diagnostic(99) == "unknown_error");
    var cov_s_1 = game_input::AxisInput { raw_axis: 600, deadzone: -1 };
    let cov_r_1 = game_input::map_action(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
