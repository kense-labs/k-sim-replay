namespace sim_replay;

import std;
import .internal.sim_replay_core;

struct ReplaySpec {
    init_pos: i64 = 0,
    init_vel: i64 = 0,
    dt_ms:    i64 = 10,
    steps:    i64 = 4,
}

struct ReplayResult {
    ok:         bool = false,
    rc:         i64  = 0,
    final_pos:  i64  = 0,
    final_vel:  i64  = 0,
    trace_hash: i64  = 0,
}

fn replay_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_time_step"; }
    if rc == 2 { return "invalid_replay_step_count"; }
    return "unknown_error";
}

fn replay_steps(req: ReplaySpec&, inputs: const i64[:]) -> ReplayResult {
    if req.dt_ms < 0 {
        return ReplayResult { ok: false, rc: 1, .. };
    }
    if req.steps < 0 || req.steps > inputs.len {
        return ReplayResult { ok: false, rc: 2, .. };
    }
    var pos = req.init_pos;
    var vel = req.init_vel;
    var h: i64 = 17;
    if req.dt_ms > 0 {
        for i in 0..req.steps {
            vel += inputs[i];
            pos += vel;
            h = sim_replay_core::mix_state(h, pos, vel);
        }
    }
    return ReplayResult { ok: true, rc: 0, final_pos: pos, final_vel: vel, trace_hash: h };
}
