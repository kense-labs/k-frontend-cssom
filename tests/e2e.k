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
    assert(frontend_cssom::cssom_diagnostic(0) == "ok");
    assert(frontend_cssom::cssom_diagnostic(1) == "index_size_error");
    assert(frontend_cssom::cssom_diagnostic(2) == "css_syntax_error");
    assert(frontend_cssom::cssom_diagnostic(3) == "stylesheet_full");
    assert(frontend_cssom::cssom_diagnostic(99) == "unknown_error");
    var cov_sf = frontend_cssom::StyleSheet { count: 1, max_rules: 1 };
    let cov_full = frontend_cssom::insert_rule(cov_sf, ".x{}", 0);
    assert(!cov_full.ok && cov_full.rc == 3);
    print("E2E OK");
}
