import std;
import num_decimal from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    for i in 200 {
        let j = i % 100;
        var d = num_decimal::Decimal { 77, 9 };
        let text = str("0.", j / 10, j % 10);
        let ok = num_decimal::parse_decimal(text, 1, i >= 100, d);
        let want = if j % 20 == 5 { j / 10 } else { (j + 5) / 10 };
        law(i, i >= 100 || j % 10 == 0, ok, if ok { d.units == want && d.scale == 1 } else { d.units == 77 && d.scale == 9 });
    }
    for i in 50 {
        var a = num_decimal::Decimal { .. };
        var b = num_decimal::Decimal { .. };
        var sum = num_decimal::Decimal { .. };
        var diff = num_decimal::Decimal { .. };
        var resc = num_decimal::Decimal { .. };
        var neg = num_decimal::Decimal { .. };
        var ab = num_decimal::Decimal { .. };
        let ok1 = num_decimal::decimal_from_int(i - 25, 2, a);
        let ok2 = num_decimal::decimal_from_int(10, 1, b);
        let ok3 = num_decimal::decimal_add(a, b, sum);
        let ok4 = num_decimal::decimal_sub(sum, b, diff);
        let ok5 = num_decimal::decimal_rescale(sum, 1, true, resc);
        let ok6 = num_decimal::decimal_neg(a, neg);
        let ok7 = num_decimal::decimal_abs(neg, ab);
        let cmp_ok = num_decimal::decimal_cmp(a, diff) == 0;
        let all_ok = ok1 && ok2 && ok3 && ok4 && ok5 && ok6 && ok7;
        let post = cmp_ok && resc.units == (i - 15) * 10 && ab.units == (if i >= 25 { (i - 25) * 100 } else { (25 - i) * 100 });
        law(200 + i, true, all_ok, post);
    }
}
