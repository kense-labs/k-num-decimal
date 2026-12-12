import std;
import num_decimal from "..";

fn main() {
    var d = num_decimal::Decimal { .. }; assert(num_decimal::parse_decimal("-12.345", 2, true, d) && d.units == -1234);
    assert(num_decimal::parse_decimal("-12.355", 2, true, d) && d.units == -1236);
    assert(!num_decimal::parse_decimal("9223372036854775807.9", 0, true, d) && d.units == -1236);
    assert(!num_decimal::parse_decimal("3.", 1, true, d) && !num_decimal::parse_decimal("+", 1, true, d));
    assert(num_decimal::parse_decimal("1", 18, false, d) && d.units == 1000000000000000000);
    print("E2E OK");
}
