import std;
import num_decimal from "..";

fn main() {
    var d = num_decimal::Decimal { .. };
    assert(num_decimal::parse_decimal("-12.345", 2, true, d) && d.units == -1234);
    assert(num_decimal::parse_decimal("-12.355", 2, true, d) && d.units == -1236);
    assert(!num_decimal::parse_decimal("9223372036854775807.9", 0, true, d) && d.units == -1236);
    assert(!num_decimal::parse_decimal("3.", 1, true, d) && !num_decimal::parse_decimal("+", 1, true, d));
    assert(num_decimal::parse_decimal("1", 18, false, d) && d.units == 1000000000000000000);
    assert(num_decimal::decimal_diagnostic(-1).len != 0 && num_decimal::decimal_diagnostic(2).len == 0);

    var a = num_decimal::Decimal { .. };
    var b = num_decimal::Decimal { .. };
    var r = num_decimal::Decimal { .. };
    assert(num_decimal::decimal_from_int(42, 2, a) && a.units == 4200 && a.scale == 2);
    assert(!num_decimal::decimal_from_int(42, 19, a));
    assert(num_decimal::parse_decimal("1.25", 2, false, b));
    assert(num_decimal::decimal_add(a, b, r) && r.units == 4325 && r.scale == 2);
    assert(num_decimal::decimal_sub(a, b, r) && r.units == 4075 && r.scale == 2);
    assert(num_decimal::decimal_cmp(a, b) == 1 && num_decimal::decimal_cmp(b, a) == -1);
    var c = num_decimal::Decimal { .. };
    assert(num_decimal::decimal_from_int(42, 0, c) && num_decimal::decimal_cmp(a, c) == 0);
    assert(num_decimal::decimal_rescale(r, 1, true, c) && c.units == 408 && c.scale == 1);
    assert(!num_decimal::decimal_rescale(r, 1, false, c));
    assert(num_decimal::decimal_neg(c, r) && r.units == -408);
    assert(num_decimal::decimal_abs(r, c) && c.units == 408);
    print("E2E OK");
}
