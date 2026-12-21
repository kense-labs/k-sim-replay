namespace sim_replay_core;

import std;

inline fn mix_state(h: i64, pos: i64, vel: i64) -> i64 {
    return (h * 131 + pos * 17 + vel + 1000000007) % 1000000007;
}
