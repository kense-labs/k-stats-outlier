import std;
import math;
import stats_outlier from "..";

fn main() {
    let xs = [10.0, 11.0, 10.0, 12.0, 9.0, 100.0];
    let r = stats_outlier::classify(xs[..], 3.5);
    assert(r.ok && r.outlier_count == 1 && r.flags[5] && !r.flags[0]);

    let s2 = [1.0, 2.0];
    let bad = stats_outlier::classify(s2[..], 3.5);
    assert(!bad.ok && bad.rc == 1);
    assert(stats_outlier::outlier_diagnostic(bad.rc) == "need 3..32 observations and positive z threshold");
    print("E2E OK");
}
