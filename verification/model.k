import std;
import frontend_cssom from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cnt in 0..3 {
        for pos in 0..4 {
            for r_i in 0..3 {
                let rule: const u8[:] = if r_i == 0 { "bad" } else if r_i == 1 { "{}" } else { "a{x:1}" };
                var s = frontend_cssom::StyleSheet { count: cnt, max_rules: 2 };
                let exp = pos >= 0 && pos <= cnt && r_i == 2 && cnt < 2;
                let r = frontend_cssom::insert_rule(s, rule, pos);
                let post = if exp {
                    r.rc == 0 && r.inserted_at == pos && s.count == cnt + 1
                } else {
                    r.rc > 0 && s.count == cnt
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
