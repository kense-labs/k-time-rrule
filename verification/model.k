import std;
import time_rrule from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for freq in 0..4 {
        for iv in 0..3 {
            for cnt in 0..3 {
                let want = (freq == 1 || freq == 2) && iv >= 1 && cnt >= 1;
                let rule = time_rrule::RRule { freq: freq, interval: iv, count: cnt, has_until: false, until_day: 0, byday_mask: 0 };
                var out: i64[>..] = [];
                let rc = time_rrule::occurrences(rule, 4, out);
                var ok = true;
                if want {
                    let step = if freq == 1 { iv } else { iv * 7 };
                    if rc != 0 || out.len != cnt { ok = false; }
                    for i in out.len {
                        if out[i] != 4 + i * step { ok = false; }
                    }
                } else {
                    if rc == 0 || out.len != 0 { ok = false; }
                }
                law(k, want, rc == 0, ok);
                k += 1;
            }
        }
    }
}
