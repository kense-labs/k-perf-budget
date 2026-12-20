import std;
import perf_budget from "..";

fn main() {
    let ok = perf_budget::check_budget(10, 20, 95, 50, 100);
    assert(ok.ok && ok.headroom_p99 == 5);

    let fail = perf_budget::check_budget(10, 20, 120, 50, 100);
    assert(!fail.ok && fail.rc == 2);
    assert(perf_budget::budget_diagnostic(fail.rc) == "latency SLA budget exceeded");

    assert(!perf_budget::check_budget(2, 10, 20, 50, 100).ok);
    print("E2E OK");
}
