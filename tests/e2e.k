import std;
import frontend_cssom from "..";

fn main() {
    var s = frontend_cssom::StyleSheet { count: 1, max_rules: 4 };
    let r = frontend_cssom::insert_rule(s, ".btn{color:red}", 1);
    assert(r.ok && r.inserted_at == 1 && s.count == 2);

    let oob = frontend_cssom::insert_rule(s, ".a{}", 5);
    assert(!oob.ok && oob.rc == 1 && s.count == 2);
    assert(frontend_cssom::cssom_diagnostic(oob.rc) == "index_size_error");

    let syn = frontend_cssom::insert_rule(s, "broken", 0);
    assert(!syn.ok && syn.rc == 2);
    print("E2E OK");
}
