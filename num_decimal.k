namespace num_decimal;

import std;

struct Decimal { units: i64 = 0, scale: i64 = 0 }

inline fn decimal_diagnostic(scale: i64) -> const u8[:] {
    if scale < 0 || scale > 18 { return "unsupported scale"; }
    return "";
}

inline fn pow10_u64(exp: i64) -> u64 {
    var p: u64 = 1;
    var i: i64 = 0;
    while i < exp { p *= 10; i += 1; }
    return p;
}

inline fn i64_abs_u64(v: i64) -> u64 {
    if v < 0 { return 0 - (v as! u64); }
    return v as! u64;
}

inline fn parse_decimal(s: const u8[:], scale: i64, round_even: bool, out: Decimal&) -> bool {
    if scale < 0 || scale > 18 || s.len == 0 { return false; }
    let neg = s[0] == '-';
    let start = if neg || s[0] == '+' { 1 } else { 0 };
    if start == s.len { return false; }
    let limit: u64 = if neg { 9223372036854775808 } else { 9223372036854775807 };
    var dot = false;
    var frac: i64 = 0;
    var first: i64 = 0;
    var tail = false;
    var mag: u64 = 0;
    for i in start..s.len {
        let c = s[i];
        if c == '.' && !dot && i > start && i + 1 < s.len { dot = true; continue; }
        if c < '0' || c > '9' { return false; }
        let d = (c - 48) as! u64;
        if dot { frac += 1; }
        if frac <= scale {
            if mag > (limit - d) / 10 { return false; }
            mag = mag * 10 + d;
        } else if frac == scale + 1 {
            first = d as! i64;
        } else if d != 0 {
            tail = true;
        }
    }
    if !round_even && (first != 0 || tail) { return false; }
    while frac < scale {
        if mag > limit / 10 { return false; }
        mag *= 10;
        frac += 1;
    }
    if first > 5 || (first == 5 && (tail || (mag & 1) == 1)) {
        if mag == limit { return false; }
        mag += 1;
    }
    let units = if neg { (0 - mag) as! i64 } else { mag as! i64 };
    out = Decimal { units, scale };
    return true;
}

inline fn decimal_from_int(value: i64, scale: i64, out: Decimal&) -> bool {
    if scale < 0 || scale > 18 { return false; }
    let factor = pow10_u64(scale);
    let neg = value < 0;
    let mag = i64_abs_u64(value);
    let limit: u64 = if neg { 9223372036854775808 } else { 9223372036854775807 };
    if mag > limit / factor { return false; }
    let scaled = mag * factor;
    let units = if neg { (0 - scaled) as! i64 } else { scaled as! i64 };
    out = Decimal { units, scale };
    return true;
}

inline fn decimal_rescale(d: Decimal, new_scale: i64, round_even: bool, out: Decimal&) -> bool {
    if d.scale < 0 || d.scale > 18 || new_scale < 0 || new_scale > 18 { return false; }
    if d.scale == new_scale { out = d; return true; }
    let neg = d.units < 0;
    let mag = i64_abs_u64(d.units);
    let limit: u64 = if neg { 9223372036854775808 } else { 9223372036854775807 };
    if new_scale > d.scale {
        let factor = pow10_u64(new_scale - d.scale);
        if mag > limit / factor { return false; }
        let scaled = mag * factor;
        let units = if neg { (0 - scaled) as! i64 } else { scaled as! i64 };
        out = Decimal { units, new_scale };
        return true;
    }
    let div = pow10_u64(d.scale - new_scale);
    var q = mag / div;
    let rem = mag % div;
    if rem != 0 {
        if !round_even { return false; }
        let half = div / 2;
        if rem > half || (rem == half && (q & 1) == 1) {
            if q == limit { return false; }
            q += 1;
        }
    }
    let units = if neg { (0 - q) as! i64 } else { q as! i64 };
    out = Decimal { units, new_scale };
    return true;
}

inline fn decimal_add(a: Decimal, b: Decimal, out: Decimal&) -> bool {
    if a.scale < 0 || a.scale > 18 || b.scale < 0 || b.scale > 18 { return false; }
    let target = if a.scale >= b.scale { a.scale } else { b.scale };
    var aa = a;
    var bb = b;
    if a.scale < target { if !decimal_rescale(a, target, false, aa) { return false; } }
    if b.scale < target { if !decimal_rescale(b, target, false, bb) { return false; } }
    let max_i64: i64 = 9223372036854775807;
    let min_i64: i64 = -9223372036854775807 - 1;
    if bb.units > 0 && aa.units > max_i64 - bb.units { return false; }
    if bb.units < 0 && aa.units < min_i64 - bb.units { return false; }
    out = Decimal { aa.units + bb.units, target };
    return true;
}

inline fn decimal_sub(a: Decimal, b: Decimal, out: Decimal&) -> bool {
    if a.scale < 0 || a.scale > 18 || b.scale < 0 || b.scale > 18 { return false; }
    let target = if a.scale >= b.scale { a.scale } else { b.scale };
    var aa = a;
    var bb = b;
    if a.scale < target { if !decimal_rescale(a, target, false, aa) { return false; } }
    if b.scale < target { if !decimal_rescale(b, target, false, bb) { return false; } }
    let max_i64: i64 = 9223372036854775807;
    let min_i64: i64 = -9223372036854775807 - 1;
    if bb.units < 0 && aa.units > max_i64 + bb.units { return false; }
    if bb.units > 0 && aa.units < min_i64 + bb.units { return false; }
    out = Decimal { aa.units - bb.units, target };
    return true;
}

inline fn decimal_cmp(a: Decimal, b: Decimal) -> i64 {
    if a.scale == b.scale {
        if a.units < b.units { return -1; }
        if a.units > b.units { return 1; }
        return 0;
    }
    let target = if a.scale >= b.scale { a.scale } else { b.scale };
    var aa = a;
    var bb = b;
    if a.scale < target {
        if !decimal_rescale(a, target, false, aa) { return if a.units < 0 { -1 } else { 1 }; }
    }
    if b.scale < target {
        if !decimal_rescale(b, target, false, bb) { return if b.units < 0 { 1 } else { -1 }; }
    }
    if aa.units < bb.units { return -1; }
    if aa.units > bb.units { return 1; }
    return 0;
}

inline fn decimal_neg(d: Decimal, out: Decimal&) -> bool {
    let min_i64: i64 = -9223372036854775807 - 1;
    if d.units == min_i64 { return false; }
    out = Decimal { -d.units, d.scale };
    return true;
}

inline fn decimal_abs(d: Decimal, out: Decimal&) -> bool {
    if d.units < 0 { return decimal_neg(d, out); }
    out = d;
    return true;
}
