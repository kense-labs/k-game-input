namespace game_input_core;

import std;

inline fn rescale_axis(raw: i64, dz: i64) -> i64 {
    let mag = abs(raw) - dz;
    let scaled = (mag * 1000) / (1000 - dz);
    return if raw < 0 { -scaled } else { scaled };
}
