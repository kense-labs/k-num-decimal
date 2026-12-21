namespace num_decimal;

import std;

struct Decimal { units: i64 = 0, scale: i64 = 0 }
inline fn decimal_diagnostic(scale: i64) -> const u8[:] { if scale < 0 || scale > 18 { return "unsupported scale"; } return ""; }
inline fn parse_decimal(s: const u8[:], scale: i64, round_even: bool, out: Decimal&) -> bool {
    if decimal_diagnostic(scale).len != 0 || s.len == 0 { return false; }
    let neg = s[0] == '-'; let start = if neg || s[0] == '+' { 1 } else { 0 };
    var dot = false; var frac = 0; var first = 0; var tail = false;
    var digits = str(""); if neg { digits.push('-'); }
    for i in start..s.len {
        let c = s[i]; if c == '.' && !dot && i > start && i + 1 < s.len { dot = true; continue; }
        if c < '0' || c > '9' { return false; }
        if dot { frac += 1; }
        if frac <= scale { digits.push(c); } else if frac == scale + 1 { first = c - 48; } else if c != '0' { tail = true; }
    }
    if start == s.len || (!round_even && (first != 0 || tail)) { return false; }
    while frac < scale { digits.push('0'); frac += 1; }
    let n, ok = parse_int(digits); if !ok { return false; }
    if first > 5 || (first == 5 && (tail || n % 2 == 1)) {
        if n == 9223372036854775807 || n == -9223372036854775807 - 1 { return false; }
        out = Decimal { if neg { n - 1 } else { n + 1 }, scale };
    } else { out = Decimal { n, scale }; }
    return true;
}
