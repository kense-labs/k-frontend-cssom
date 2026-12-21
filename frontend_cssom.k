namespace frontend_cssom;

import std;
import .internal.frontend_cssom_core;

struct StyleSheet {
    count:     i64 = 0,
    max_rules: i64 = 8,
}

struct RuleResult {
    ok:          bool = false,
    rc:          i64  = 0,
    inserted_at: i64  = -1,
    count:       i64  = 0,
}

inline fn cssom_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "index_size_error"; }
    if rc == 2 { return "css_syntax_error"; }
    if rc == 3 { return "stylesheet_full"; }
    return "unknown_error";
}

inline fn insert_rule(sheet: StyleSheet&, rule: const u8[:], idx: i64) -> RuleResult {
    if idx < 0 || idx > sheet.count {
        return RuleResult { ok: false, rc: 1, count: sheet.count, .. };
    }
    if !frontend_cssom_core::has_braces(rule) {
        return RuleResult { ok: false, rc: 2, count: sheet.count, .. };
    }
    if sheet.count >= sheet.max_rules {
        return RuleResult { ok: false, rc: 3, count: sheet.count, .. };
    }
    sheet.count += 1;
    return RuleResult { ok: true, rc: 0, inserted_at: idx, count: sheet.count };
}
