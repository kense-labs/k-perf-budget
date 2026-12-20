import std;
import perf_budget from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let scs = [2, 5];
    let p50s = [30, 60];
    let p99s = [20, 80, 100, 120];
    for si in 0..2 {
        for i5 in 0..2 {
            for i9 in 0..4 {
                let sc = scs[si];
                let p50 = p50s[i5];
                let p99 = p99s[i9];
                let exp = sc >= 3 && p99 >= p50 && p50 <= 50 && p99 <= 100;
                let r = perf_budget::check_budget(sc, p50, p99, 50, 100);
                let post = if exp { r.rc == 0 && r.headroom_p99 == 100 - p99 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
