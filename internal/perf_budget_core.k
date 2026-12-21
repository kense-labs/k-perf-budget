namespace perf_budget_core;

import std;

inline fn thresholds_ok(max_p50: i64, max_p99: i64) -> bool {
    return max_p50 > 0 && max_p99 >= max_p50;
}
