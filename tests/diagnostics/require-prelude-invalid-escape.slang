// A malformed escape in a [RequirePrelude(...)] string must be diagnosed
// exactly once: the parser decodes the literal, and the attribute check must
// not decode it a second time (it reuses the decoded expression value).
//
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):-target spirv

[RequirePrelude(cpp, "a\u12b")]
void f() {}
//CHECK: \u must be followed by 4 hex digits
