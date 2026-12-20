import std;
import sim_replay from "..";

fn main() {
    let inp: i64[4] = [1, 1, 0, -1];
    var sp = sim_replay::ReplaySpec { init_pos: 0, init_vel: 0, dt_ms: 10, steps: 4 };
    let r1 = sim_replay::replay_steps(sp, inp[..]);
    let r2 = sim_replay::replay_steps(sp, inp[..]);
    assert(r1.ok && r1.final_vel == 1 && r1.final_pos == 6 && r1.trace_hash == r2.trace_hash);

    var bad = sim_replay::ReplaySpec { init_pos: 0, init_vel: 0, dt_ms: 10, steps: -1 };
    let e = sim_replay::replay_steps(bad, inp[..]);
    assert(!e.ok && e.rc == 2);
    assert(sim_replay::replay_diagnostic(e.rc) == "invalid_replay_step_count");
    assert(sim_replay::replay_diagnostic(0) == "ok");
    assert(sim_replay::replay_diagnostic(1) == "invalid_time_step");
    assert(sim_replay::replay_diagnostic(2) == "invalid_replay_step_count");
    assert(sim_replay::replay_diagnostic(99) == "unknown_error");
    var cov_s_1 = sim_replay::ReplaySpec { init_pos: 0, init_vel: 0, dt_ms: -1, steps: 4 };
    let cov_r_1 = sim_replay::replay_steps(cov_s_1, inp[..]);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
