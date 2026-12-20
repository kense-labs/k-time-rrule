import std;
import time_rrule from "..";

fn main() {
    // 01: DAILY every 2 days with until cap
    var days: i64[>..] = [];
    let r1 = time_rrule::RRule { freq: 1, interval: 2, count: 5, has_until: true, until_day: 104, byday_mask: 0 };
    assert(time_rrule::occurrences(r1, 100, days) == 0 && days.len == 3);
    assert(days[0] == 100 && days[1] == 102 && days[2] == 104);

    // 02: invalid frequency & interval diagnostics
    var bad: i64[>..] = [];
    let r_bad = time_rrule::RRule { freq: 1, interval: 0, count: 3, has_until: false, until_day: 0, byday_mask: 0 };
    let rc_b = time_rrule::occurrences(r_bad, 0, bad);
    assert(rc_b == 2 && time_rrule::rrule_diagnostic(rc_b) == "invalid interval or count");

    // 03: WEEKLY Mon+Wed (bits 0 and 2 => mask 5) starting on a Monday (epoch_day = 4 is 1970-01-05 Mon)
    var wdays: i64[>..] = [];
    let r2 = time_rrule::RRule { freq: 2, interval: 1, count: 4, has_until: false, until_day: 0, byday_mask: 5 };
    assert(time_rrule::occurrences(r2, 4, wdays) == 0 && wdays.len == 4);
    assert(wdays[0] == 4 && wdays[1] == 6 && wdays[2] == 11 && wdays[3] == 13);

    // 04: unsupported frequency & diagnostics
    let r_freq = time_rrule::RRule { freq: 3, interval: 1, count: 2, has_until: false, until_day: 0, byday_mask: 0 };
    let rc_f = time_rrule::occurrences(r_freq, 0, bad);
    assert(rc_f == 1 && time_rrule::rrule_diagnostic(rc_f) == "unsupported recurrence frequency");
    assert(time_rrule::rrule_diagnostic(0) == "ok");
    print("E2E OK");
}
