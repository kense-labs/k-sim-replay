import std;
import sim_replay from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let inp:  i64[4] = [1, 1, 0, -1];
    let stps: i64[4] = [-1, 0, 4, 5];
    let dts:  i64[2] = [0, 10];
    for si in 0..4 {
        for di in 0..2 {
            let st = stps[si];
            let dt = dts[di];
            var sp = sim_replay::ReplaySpec { init_pos: 3, init_vel: 0, dt_ms: dt, steps: st };
            let res = sim_replay::replay_steps(sp, inp[..]);
            let exp = st >= 0 && st <= 4;
            let post = if exp {
                res.rc == 0 && (dt > 0 || (res.final_pos == 3 && res.final_vel == 0))
            } else {
                res.rc > 0 && res.trace_hash == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
