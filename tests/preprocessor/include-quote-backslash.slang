//TEST:SIMPLE:
// Quote-form #include with Windows-style backslash path separators.
//
// A backslash in a quoted include path is a path separator, not an escape
// introducer: the path is taken literally (see getFileNameTokenValue) and
// resolved as-is, even when a path component starts with 'u', 'U' or 'x',
// which would otherwise look like a malformed '\u'/'\U'/'\x' escape.

#include "include-backslash\util\dep.slang.h"
#include "include-backslash\Utility\dep2.slang.h"
#include "include-backslash\x-ray\dep3.slang.h"

int baz() { return bar() + bar2() + bar3(); }
