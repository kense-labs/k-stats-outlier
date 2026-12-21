namespace stats_outlier;

import std;
import math;
import .internal.stats_outlier_core;

struct OutlierResult {
    ok:            bool     = false,
    rc:            i64      = 0,
    median:        f64      = 0.0,
    mad:           f64      = 0.0,
    outlier_count: i64      = 0,
    flags:         bool[32] = [false; 32],
}

inline fn outlier_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "need 3..32 observations and positive z threshold";
}

inline fn classify(xs: const f64[:], z_thresh: f64) -> OutlierResult {
    let n = xs.len;
    if n < 3 || n > 32 || z_thresh <= 0.0 {
        return OutlierResult { ok: false, rc: 1, .. };
    }
    var buf: f64[32] = [0.0; 32];
    for i in 0..n { buf[i] = xs[i]; }
    stats_outlier_core::sort_f64(buf[..], n);
    let med = stats_outlier_core::median_sorted(buf[..], n);
    var devs: f64[32] = [0.0; 32];
    for i in 0..n { devs[i] = abs(xs[i] - med); }
    stats_outlier_core::sort_f64(devs[..], n);
    let mad = stats_outlier_core::median_sorted(devs[..], n);
    var out = OutlierResult { ok: true, rc: 0, median: med, mad: mad, .. };
    for i in 0..n {
        let d = abs(xs[i] - med);
        let is_out = if mad <= 1.0e-12 { d > 1.0e-12 } else { (0.6745 * d / mad) > z_thresh };
        out.flags[i] = is_out;
        if is_out { out.outlier_count += 1; }
    }
    return out;
}
