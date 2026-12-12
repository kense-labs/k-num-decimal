import std;
import num_decimal from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 200 { let j = i % 100; var d = num_decimal::Decimal { 77, 9 }; let text = str("0.", j / 10, j % 10);
        let ok = num_decimal::parse_decimal(text, 1, i >= 100, d);
        let want = if j % 20 == 5 { j / 10 } else { (j + 5) / 10 };
        law(i, i >= 100 || j % 10 == 0, ok, if ok { d.units == want && d.scale == 1 } else { d.units == 77 && d.scale == 9 }); }
}
