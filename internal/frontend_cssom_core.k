namespace frontend_cssom_core;

inline fn has_braces(rule: const u8[:]) -> bool {
    var open = -1;
    var close = -1;
    for i in 0..rule.len {
        if rule[i] == 123 && open == -1 { open = i; }
        if rule[i] == 125 { close = i; }
    }
    return open > 0 && close > open;
}
