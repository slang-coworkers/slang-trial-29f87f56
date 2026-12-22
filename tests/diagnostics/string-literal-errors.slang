// Diagnostic test for malformed escape sequences in string literals.
//
// A string literal's escapes are validated when the literal's value is
// decoded, not while it is lexed: a string-literal token can also be consumed
// raw as a file name (see getFileNameTokenValue), where a '\' is an ordinary
// path separator rather than an escape introducer. These grammar errors are
// therefore diagnosed during parsing, like the unknown-escape and
// out-of-range-value cases in string-literal-errors-value.slang.
//
// See docs/language-reference/expressions-literal.md for the literal format.
//
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

void main()
{
    // A '\u' escape requires exactly 4 hex digits.
    String a = "\u12";
    //CHECK: \u must be followed by 4 hex digits

    // A '\U' escape requires exactly 8 hex digits.
    String b = "\U1234";
    //CHECK: \U must be followed by 8 hex digits

    // A '\x' escape requires at least one hex digit.
    String c = "\x";
    //CHECK: invalid string escape: '\x'

    // The braced forms require at least one hex digit between the braces.
    String d = "\x{}";
    //CHECK: invalid string escape: '\x{}'

    String e = "\u{}";
    //CHECK: invalid string escape: '\u{}'

    // A braced escape must be terminated with a closing brace.
    String f = "\u{12";
    //CHECK: invalid string escape: '\u{12'
}
