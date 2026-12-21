namespace time_rrule;
import std;
import .internal.time_rrule_core;

struct RRule {
    // freq: 1=DAILY, 2=WEEKLY
    freq:      i64  = 1,
    interval:  i64  = 1,
    count:     i64  = 5,
    has_until: bool = false,
    until_day: i64  = 0,
    // For WEEKLY: 7-bit Mon..Sun mask (0 means start_day's weekday)
    byday_mask: i64 = 0,
}

inline fn rrule_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported recurrence frequency"; }
    return "invalid interval or count";
}

inline fn occurrences(rule: RRule, start_day: i64, out_days: i64[>..]&) -> i64 {
    if rule.freq != 1 && rule.freq != 2 {
        return 1;
    }
    if rule.interval < 1 || rule.count < 1 || rule.count > 64 {
        return 2;
    }
    if rule.freq == 1 {
        var cur = start_day;
        var produced: i64 = 0;
        while produced < rule.count {
            if rule.has_until && cur > rule.until_day { break; }
            out_days.push(cur);
            produced += 1;
            cur += rule.interval;
        }
        return 0;
    }
    let start_wd = time_rrule_core::weekday_mon0(start_day);
    let mask = if (rule.byday_mask & 127) == 0 { 1 << start_wd } else { rule.byday_mask & 127 };
    let base_week = time_rrule_core::week_index(start_day);
    var cur = start_day;
    var produced:  i64 = 0;
    var steps_lim: i64 = 0;
    while produced < rule.count && steps_lim < 4096 {
        if rule.has_until && cur > rule.until_day { break; }
        let wdiff = time_rrule_core::week_index(cur) - base_week;
        let wd = time_rrule_core::weekday_mon0(cur);
        if (wdiff % rule.interval) == 0 && (((mask >> wd) & 1) != 0) {
            out_days.push(cur);
            produced += 1;
        }
        cur += 1;
        steps_lim += 1;
    }
    return 0;
}
