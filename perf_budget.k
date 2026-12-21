namespace perf_budget;

import std;
import .internal.perf_budget_core;

struct BudgetVerdict {
    ok:           bool = false,
    rc:           i64  = 0,
    headroom_p99: i64  = 0,
}

inline fn budget_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "insufficient samples (<3) or invalid SLA thresholds"; }
    return "latency SLA budget exceeded";
}

inline fn check_budget(samples: i64, p50: i64, p99: i64, max_p50: i64, max_p99: i64) -> BudgetVerdict {
    if samples < 3 || p50 < 0 || p99 < p50 || !perf_budget_core::thresholds_ok(max_p50, max_p99) {
        return BudgetVerdict { ok: false, rc: 1, headroom_p99: 0 };
    }
    if p50 > max_p50 || p99 > max_p99 {
        return BudgetVerdict { ok: false, rc: 2, headroom_p99: max_p99 - p99 };
    }
    return BudgetVerdict { ok: true, rc: 0, headroom_p99: max_p99 - p99 };
}
