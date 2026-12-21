namespace game_input;

import std;
import .internal.game_input_core;

struct AxisInput {
    raw_axis: i64 = 500,
    deadzone: i64 = 200,
}

struct ActionOutput {
    ok:        bool = false,
    rc:        i64  = 0,
    value:     i64  = 0,
    triggered: bool = false,
}

inline fn input_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "axis_out_of_range"; }
    if rc == 2 { return "invalid_deadzone"; }
    return "unknown_error";
}

inline fn map_action(req: AxisInput&) -> ActionOutput {
    if req.raw_axis < -1000 || req.raw_axis > 1000 {
        return ActionOutput { ok: false, rc: 1, .. };
    }
    if req.deadzone < 0 || req.deadzone >= 1000 {
        return ActionOutput { ok: false, rc: 2, .. };
    }
    if abs(req.raw_axis) <= req.deadzone {
        return ActionOutput { ok: true, rc: 0, value: 0, triggered: false };
    }
    let v = game_input_core::rescale_axis(req.raw_axis, req.deadzone);
    return ActionOutput { ok: true, rc: 0, value: v, triggered: true };
}
