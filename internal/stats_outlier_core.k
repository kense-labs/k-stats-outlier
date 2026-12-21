namespace stats_outlier_core;

import std;

inline fn median_sorted(a: const f64[:], n: i64) -> f64 {
    if (n % 2) == 1 { return a[n / 2]; }
    return 0.5 * (a[n / 2 - 1] + a[n / 2]);
}

inline fn sort_f64(a: f64[:], n: i64) {
    for i in 0..n {
        for j in (i + 1)..n {
            if a[j] < a[i] { let t = a[i]; a[i] = a[j]; a[j] = t; }
        }
    }
}
