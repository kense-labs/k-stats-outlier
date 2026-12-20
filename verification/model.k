import std;
import math;
import stats_outlier from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 2..5 {
        for spike in 0..2 {
            for z_ok in 0..2 {
                var xs: f64[>..] = [];
                for i in 0..n {
                    xs.push(if i == n - 1 && spike == 1 { 50.0 } else { 1.0 });
                }
                let z = if z_ok == 1 { 3.5 } else { 0.0 };
                let res = stats_outlier::classify(xs[..], z);
                let exp = n >= 3 && z_ok == 1;
                let post = if exp {
                    res.rc == 0 && res.outlier_count == (if spike == 1 { 1 } else { 0 })
                } else {
                    res.rc == 1
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
