namespace time_rrule_core;
import std;

inline fn weekday_mon0(epoch_day: i64) -> i64 {
    var r = (epoch_day + 3) % 7;
    if r < 0 { r += 7; }
    return r;
}

inline fn week_index(epoch_day: i64) -> i64 {
    // Weeks starting Monday; 1970-01-01 is Thu (+3)
    let shifted = epoch_day + 3;
    return if shifted >= 0 { shifted / 7 } else { (shifted - 6) / 7 };
}
