# New in PPL 3.50 and 4.x

Icy Board evolves PPL through an explicit *language version*. A source can put
`;$LANGVERSION 350` or `;$LANGVERSION 400` in its header; the same choice is
available as `pplc --lang-version`, `[compiler] language_version` in `ppl.toml`
and the `PPL_LANG_VERSION` environment default.

For API lookup, use the [PPL 4.00 object and library reference](source/ppl/objects.md)
and its [complete type/member index](source/ppl/api/index.md). This chapter
provides the detailed behavioral explanations linked from those member pages.

The *runtime version* is separate. It controls the PPE format written to disk.
Icy Board writes one runtime of its own, 4.00. Lower supported targets use
PCBoard formats. The table distinguishes syntax that can lower to classic
instructions from features requiring the 4.00 container or APIs.

| Feature | Language | Minimum runtime | What it adds |
| :--- | :---: | :---: | :--- |
| Scalar variable initializer | 350 | any compatible runtime | `INTEGER n = 1` |
| Array initializer | 350 | any compatible runtime | `INTEGER values = { 1, 2, 3 }` |
| Bracket indexing | 350 | any compatible runtime | `values[0]` without confusing indexing with a call |
| Compound assignment | 350 | any compatible runtime | `+=`, `-=`, `*=`, `/=`, `%=`, `&=`, `|=` |
| Post-test and infinite loops | 350 | any compatible runtime | `REPEAT ... UNTIL`, `LOOP ... ENDLOOP` |
| Optional parentheses | 350 | any compatible runtime | `IF condition THEN`, `WHILE condition ...` |
| Typed constants | 350 | any compatible runtime | `CONST`, erased to its value during compilation |
| Open nominal enums | 350 | 400 for storage and explicit conversion | `ENUM ... ENDENUM`, scoped members such as `Color.Red`; member constants alone can target classic runtimes |
| Compile-time modules | 350 | any compatible runtime | `MODULE`, visibility sections and `IMPORT ... AS ...` namespaces |
| Routine parameters | 400 | 400 | Pass a matching function or procedure as a checked callable value |
| Main-program block | 400 | 400 | Real `BEGIN ... END`; `EXIT` replaces the old terminating use of `END` |
| Short-circuit logic | 400 | 400 | `&&` and `\|\|` skip the right operand when the left determines the result |
| Board objects and member calls | 400 | 400 | `CONFERENCE`, `DIRECTORY`, `AREA`, `DOOR`, `PASSWORD`, `Board`, `Session` |
| Message-area identifiers | 400 | 400 | `MSGAREAID` and `AreaId(conf, area)` |
| Overloaded built-ins | 400 | 400 | Argument-count overloads such as `Len(array, dim)` |
| Web requests | 400 | 400 | String-returning function and file-writing statement forms |
| Binary conversion and checksums | 400 | 400 | `BYTES`, `Checksum`, `TOBYTES`, base64 and checksum members |
| Calendar dates and UTC timestamps | 400 | 400 | Native `DATE`, `TIME`, `TIMESTAMP`, checked calendar methods and explicit legacy bridges |
| Extensible user contacts | 400 | 400 | `CONTACT` records on `Session.User` |
| User-defined records | 400 | 400 | `TYPE ... ENDTYPE`, nested fields, arrays of records and nominal type checking |
| Named record literals | 400 | 400 | `Point { X = 1, Y = 2 }` with checked and optional fields |
| Terminal multimedia | 400 | 400 | Sixel/JXL graphics, SyncTERM audio, mouse and physical key events |
| Regular expressions | 400 | 400 | Compiled Unicode patterns, captures, replacement and splitting |

Several compiler improvements are deliberately **not** tied to 3.50. The
compiler collects routine signatures before generating code, so `DECLARE` is
optional at every language version. `RETURN expression` is likewise accepted
when compiling classic source. In both cases the generated PPE uses ordinary
old instructions. Whether an authored declaration must match its implementation
depends on the source language, as described below.
Routine documentation is not in the table either, for the same reason.

## Calendar dates, times and timestamps

Source language **400** maps `DATE` to a validated calendar date and `TIME` to
a time of day, both without a timezone. `TIMESTAMP` is an instant in UTC.
They use Chrono calendar values, not PCBoard day numbers or arbitrary integers.
Language versions below 400 and already compiled PPEs retain their original
type IDs, opcodes, date formatting and arithmetic. Recompiling old source as
400 deliberately changes `DATE`, `TIME`, `DATE()`, `TIME()`, `MKDATE`, `TODATE`
and `TOTIME`; select the original language version to preserve old semantics.

```ppl
;$LANGVERSION 400
DATE birthday = DATE.Create(1883, 9, 15)
TIME clock = TIME.Parse("00:30:00.123456789")
TIMESTAMP instant = TIMESTAMP.FromUtc(birthday, clock)
PRINTLN birthday.WithYear(1983).Format("%d-%m-%Y")
PRINTLN instant
EXIT
```

Default values are **empty**, distinct from midnight and the Unix epoch.
`value.IsEmpty` tests this state. Empty text parses as empty and empty values
format as empty text. Nonempty dates print as `YYYY-MM-DD`, times as
`HH:MM:SS[.fraction]`, and timestamps as RFC3339 UTC text ending in `Z`.
Timestamp parsing requires an explicit offset, normalizes to UTC, and retains
nanoseconds. No implicit local-time-to-UTC conversion is performed.

| Type | Static methods | Instance properties and methods |
| :--- | :--- | :--- |
| All three | `Parse(STRING)` | `IsEmpty`, `Format(STRING)` |
| `DATE` | `Today()`, `Create(year, month, day)` | `Year`, `Month`, `Day`, `DayOfWeek`, `WithYear(year)`, `AddDays(LONG)`, `DaysUntil(DATE)`, `ToLegacy()` |
| `TIME` | `Now()`, `Create(hour, minute, second)` | `Hour`, `Minute`, `Second`, `Nanosecond`, `ToLegacy()` |
| `TIMESTAMP` | `Now()`, `FromUtc(DATE, TIME)`, `FromUnix(LONG)` | `UtcDate`, `UtcTime`, `UnixSeconds`, `Nanosecond`, `AddSeconds(LONG)`, `SecondsUntil(TIMESTAMP)` |

`Today()` and `TIME.Now()` use the host's local clock; `TIMESTAMP.Now()` uses
UTC. `DayOfWeek` uses Sunday=0. Difference methods return signed whole days
or seconds from the receiver to the argument; fractional seconds truncate
toward zero. Calendar/time constructors take integer components. Changes
return new values and never modify the receiver. Invalid dates (including
invalid leap-day year replacements), overflow, incompatible conversions and
reading components of empty values raise runtime errors; they do not silently
wrap or substitute a date. A failed assignment does not publish its result.
Temporal expression errors terminate the PPE rather than returning a sentinel.
File codec failures use `FERR`/`Error.Last()` and preserve the destination.

`Format` uses Chrono strftime directives, for example `%d-%m-%Y`. Invalid
directives or components unavailable on the type are errors. Values of the
same kind can be compared, including a native value against a legacy one; use
methods for calendar and timestamp changes instead of integer arithmetic or
`INC`/`DEC`.

Native `TIME` supports these arithmetic operations:

| Expression | Result |
| --- | --- |
| `later - earlier` (both `TIME`) | Signed seconds as `DOUBLE`, including fractional seconds |
| `clock + seconds` | New `TIME`, shifted forward by the numeric seconds |
| `clock - seconds` | New `TIME`, shifted backward by the numeric seconds |

Offsets may be negative or fractional; shifts round to the nearest nanosecond
and wrap at midnight. `+=` and `-=` also work. Differences do not wrap:
`00:01:00 - 23:59:00` is `-86280` seconds. Use `TIMESTAMP` for elapsed time
across dates. Empty operands and non-finite offsets raise errors. `TIME + TIME`,
numeric-left arithmetic, multiplication, division, remainder and powers remain
invalid. Mixed native/legacy `TIME` subtraction widens the legacy operand;
pure legacy arithmetic is unchanged.

```ppl
TIME started = TIME.Now()
TIME deadline = started + 60
DOUBLE elapsed = TIME.Now() - started
IF elapsed <= 60 THEN
	PRINTLN "Within one minute"
ENDIF
```

`CONST DATE value = "1983-09-15"` and analogous `TIME`/`TIMESTAMP`
constants validate at compile time. Arrays, record fields and typed routine
parameters/results preserve the value types.

Temporal values are not implicit conditions: `IF`, `WHILE`, `UNTIL`, `NOT`,
`AND` and `OR` require an explicit boolean expression. Use `value.IsEmpty`, a
same-type comparison, or `TOBOOLEAN(value)` (false for empty, true for nonempty).
Legacy numeric `DATE`/`TIME` conditions retain their pre-400 behavior.

`EDATE`, `DDATE`, `TOEDATE` and `TODDATE` remain legacy operations and warn in
400. `date.ToLegacy()` explicitly produces the old DATE value, rejecting dates
outside its representable range. `time.ToLegacy()` rejects subsecond loss;
empty becomes legacy zero (which also represents midnight for legacy TIME).
`TOEDATE(date)` and `TODDATE(date)` use the checked legacy bridge. Free
component functions (`YEAR`, `DOW`, `HOUR`, etc.) use modern components for
modern arguments and retain their legacy path for legacy values, strings and
numbers.

The bridge is implicit in the safe direction only. A legacy `DATE`, `EDATE` or
`DDATE` widens to a native DATE and a legacy `TIME` widens to a native TIME
in assignments, same-kind scalar comparisons, member arguments, host object
members and typed value parameters. Whole-array assignments and value parameters
convert elements while preserving rank; `VAR` parameters require identical
temporal types because returning a native value to legacy storage would need
the reverse conversion.

Legacy date zero becomes the empty DATE. Legacy time zero becomes nonempty
midnight (`00:00:00`), not the empty TIME. Legacy time counts outside `0..86399`
are invalid and raise conversion errors, including in mixed comparisons.
Valid old data and old functions remain usable without conversion calls:

```PPL
DATE lastCall = U_LDate()
IF Session.User.BirthDate = MkDate(1996, 3, 15) PRINTLN "birthday"
TIMESTAMP seen = TIMESTAMP.FromUtc(U_LDate(), U_LTime())
```

Widening never crosses kinds: a legacy TIME is not a DATE, and a day count is
not an instant. The reverse direction loses range or precision and stays
explicit through `.ToLegacy()`. `TODATE(legacyDate)` and `TOTIME(legacyTime)`
remain available where an explicit conversion reads better.

The PPL 400 Board/object API uses native types throughout, with no legacy
date/time or bounded-string types in its host signatures:

* `USER.BirthDate` (also `Birthday`), `ExpirationDate` and `PasswordExpires`
	are native DATE values. Writes on `Session.User` require nonempty dates and
	store midnight UTC; persistence/validation failures update `Error.Last()`.
* `USER.FirstDateOn`, `LastDateOn` and `LastDirRead` expose native DATE values
	derived from the stored UTC timestamps.
* `USER.ExpiresAt` and `PasswordExpiresAt` are writable UTC TIMESTAMP values.
	They require nonempty values and preserve the full timestamp precision.
* `USER.FirstOn`, `LastOn` and `LastDirectoryRead`, `MSG.WrittenAt` and
	`FILEENTRY.Timestamp` expose UTC timestamps with the backing data's precision.
* `MSG.Date` and `FILEENTRY.Date` are native DATE values; `MSG.Time` is a native
	TIME. Invalid User, Msg and FileEntry objects return empty temporal values.
* `ZIPWRITER.SetTimestamp(date, time)` takes native, nonempty DATE and TIME
	values. Omit both arguments to clear the override. Years must be 1980..2107;
	ZIP discards subseconds and odd seconds. Invalid values leave it unchanged.
* `ZIPWRITER.SetTimestampUtc(TIMESTAMP)` uses UTC components, permits years
	1980..2107, and follows ZIP's two-second precision (subseconds and odd seconds
	are discarded). Empty clears the override. Invalid values leave it unchanged.

This deliberately changes the affected PPL 400 host import signatures. PPEs
compiled against their previous legacy signatures must be recompiled. Remove
`.ToLegacy()` from calls to these object members and use native TIME values
instead of numeric seconds in `SetTimestamp`. Pre-400 PPEs, legacy free
functions, statements and `GETUSER`/`PUTUSER` variables remain unchanged;
use explicit legacy bridges when calling those APIs. `EVENT.Time` remains an
elapsed millisecond counter, not a UTC timestamp.

`TOBYTES(value)`, `FREAD`/`FWRITE` (size **13**) and binary record I/O use the
stable representation described in [PPE format](ppe_format.md#temporal-values).
Text record I/O uses ISO/RFC3339. Raw host memory layout is never serialized.

## Logical evaluation and operator precedence

From **language 400**, `&&` and `||` short-circuit: `left && right` evaluates
`right` only when `left` is true; `left || right` evaluates it only when `left`
is false. Evaluation proceeds left to right, once per required operand. These
operators work in every expression context, including arguments and loop
conditions. Both operands are still checked for valid names and types, even
when execution skips the right operand.

`&` and `|` continue to evaluate both operands. Logical operations produce
`BOOLEAN` and retain the existing scalar truth-value conversions; numeric
operands do not turn these into bitwise operations. Enum bit operations remain
available through `&` and `|` on matching enum types, not through `&&` or `||`.
Integer bit operations remain the separate `AND()` and `OR()` functions.

In **languages below 400**, `&&` is an alias of `&`, and `||` is an alias of `|`:
all four evaluate both operands. This also holds when compiling legacy source
for runtime 400. Existing PPE files retain their original evaluation behavior.
Recompiling source as language 400 can therefore remove right-hand side effects;
use `&` or `|` where complete evaluation is intentional. No new keyword is added.

All language versions use original PPLC precedence, strongest first:

| Level | Operators |
| :--- | :--- |
| Unary sign | unary `+`, unary `-` |
| Power | `^` |
| Multiplication | `*`, `/`, `%` |
| Addition | `+`, `-` |
| Comparison | `=`, `<>`, `<`, `<=`, `>`, `>=` and their aliases |
| Logical negation | `!` |
| Logical AND | `&`, `&&` |
| Logical OR | `\|`, `\|\|` |

Binary operators at the same level associate left to right, including power.
Parentheses override these rules. Thus `TRUE | FALSE & FALSE` is true,
`!1 = 2` means `!(1 = 2)`, `-2^2` is 4, and `2^3^2` is 64. Correcting the
previous equal precedence of AND/OR and the overly strong NOT is a compiler
compatibility fix, not a language-400-only rule. Existing compiled PPE trees
are not regrouped; decompilation inserts parentheses where required.

Runtime 400 stores short-circuit expressions in its versioned `CODE` section.
They survive serialization, loading and decompilation with their evaluation
order intact. They do not require an in-memory-only execution path; see the
[PPE 400 format](ppe_format.md#runtime-400-container).

## DECLARE contracts and language versions

In **language 400**, an explicit `DECLARE` must match its implementation:
routine kind, parameter count, parameter types (including nominal enum/record
identity), `VAR` modes, array ranks, exact bounds and dynamic markers are
checked. Function return type and rank must match too. These checks recurse
through callback signatures; parameter names are irrelevant. In particular,
`INTEGER values[]` and `INTEGER values[0]` are different declarations. This
signature check does not prevent a whole-array argument from supplying its
current bounds at call time. `DECLARE` remains optional.

In **languages below 400**, the PPLC-compatible contract is deliberately
permissive: parameter count must match, but implementation parameter types,
`VAR` modes, dimensions and function result type win over the declaration.
An explicit `DECLARE PROCEDURE` may have a `FUNCTION` implementation, which
is normalized to a procedure with no function result slot; the reverse is
rejected. Even in this special case, `VAR` comes from the **implementation**,
not the declaration. This does not allow `VAR` on a genuine function.

The compiler and language server collect legacy implementation signatures
package-wide after module qualification and routine-kind normalization, before
checking calls, including calls whose implementation is in another file.
Strictness follows source language, not the output format: language 340 or 350
targeting runtime 400 still uses the legacy contract. Modern features retain
their separate runtime requirements.

Enums are an IcyBoard extension, not part of the DOS contract. From language
350 onward, enum parameters must match their declaration in nominal type,
`VAR`, rank and bounds; enum result types must match too. Classic parameter
types retain the legacy rules above.

The [DECLARE audit](../compat/DECLARE_AUDIT.md) gives the exact evidence scope:
23 authored probes against original PPLC 3.40, with IcyBoard legacy compiler
coverage for language/runtime 340/340, 340/400 and 350/400. It does not claim
identical diagnostics, byte-identical PPEs or compatibility with every original
compiler version.

## Routine documentation

A contiguous block of `;;;` comments documents the function, procedure or
`DECLARE` statement immediately below it. The text is Markdown and follows the
usual Rust documentation style for summaries, headings, lists and fenced PPL
examples:

```PPL
;;; Draws one item in the visible list.
;;;
;;; # Arguments
;;;
;;; - `item` - Zero-based item index.
;;; - `row` - Screen row where the item is drawn.
PROCEDURE DrawRow(INTEGER item, INTEGER row)
	PRINTLN item, row
ENDPROC
```

One optional space after `;;;` is removed; other Markdown indentation and
Unicode text are preserved. A blank line or ordinary comment breaks attachment.
When both a `DECLARE` statement and its implementation have documentation, the
declaration is canonical.

A `;;;` block is an ordinary comment to the compiler, so it needs no language
version and changes no PPE: the text never reaches the file. It is read by the
language server, which shows it in hover, completion and signature help, and a
source written for any language version can carry it.

## Language version 3.50

Most 3.50 syntax lowers to classic PPE instructions: constants, loops,
initializers, brackets, compound assignments and modules can target an old
runtime. Enum member constants can too; nominal enum storage and explicit
conversions require runtime 400, equally for language 350 and 400.

### Initializers and indexing

```PPL
INTEGER count = 1
INTEGER values = { 10, 20, 30 }

values[0] += count
```

Compound assignments evaluate their target indices from left to right exactly
once, then read the target, evaluate the right-hand side, and write back to the
same target. An object-property target also retains the original receiver even
if the right-hand side reassigns the variable that held it.

The brace initializer declares the array and determines its size. Parenthesis
indexing remains valid for old source; brackets are recommended because they
cannot be mistaken for a function call. Below 350 all three bracket kinds were
merely other ways of writing `( )`, so this is where they gain a meaning of
their own rather than where they first parse.

### Loops

From language 350, parentheses can group just part of an `IF`, `ELSEIF` or
`WHILE` condition, for example `IF (count + 1) > limit THEN`. In earlier
languages, parentheses must enclose the whole condition.

```PPL
REPEAT
	count += 1
UNTIL count >= 10

LOOP
	IF Finished() BREAK
ENDLOOP
```

`CONTINUE` and `BREAK` work in both forms. At 3.50, `LOOP` becomes a real
keyword and is no longer the old alias for `CONTINUE`; `QUIT` is no longer an
alias for `BREAK`.

### Constants and enums

```PPL
CONST INTEGER MaxAttempts = 3

ENUM Color
	Red
	Green = 5
	Blue
ENDENUM

Color selected = Color.Green
```

Constants are typed compile-time expressions. Enums are open nominal integer types:
members are scoped below the enum name, and two different enum types cannot be
mixed merely because their stored numbers match. Their first declared member
is the default, even when its value is not zero. Every signed 32-bit integer is
a valid enum value, including unnamed flag combinations. The PPE stores ordered
enum metadata, not an allowed-value restriction. Optional `--debug` data also
preserves source names; without it the decompiler synthesizes user-enum names.

### Modules and imports

A source file can place its declarations in a compile-time namespace. Declarations
are public by default; a standalone `PRIVATE` or `PUBLIC` line changes the
visibility of the declarations which follow it:

```PPL
MODULE TerminalList

PROCEDURE Draw()
ENDPROC

PRIVATE

INTEGER selected

PROCEDURE ClearRow(INTEGER row)
ENDPROC

ENDMODULE
```

Another source in the same package imports the module under a local alias and
qualifies public routines, values and types through that alias:

```PPL
IMPORT TerminalList AS List

List.Draw()
```

`PUBLIC` and `PRIVATE` are context-sensitive section words only inside a module,
so existing variables with those names remain valid elsewhere. Imports are local
aliases and are never re-exported. Private declarations remain available to code
inside their own module but cannot be reached through an import. Module names,
imports and visibility are removed while compiling; the result is still one
self-contained PPE and the syntax itself adds no runtime requirement.

A module declares; it has no program of its own. Variables, constants, types and
routines are allowed, executable statements are not, because the module would
otherwise run inside whichever program imports it.

Module-level variable initializers must be constant expressions: literals,
`CONST` references, enum members, parentheses and unary/binary operations on
these values. Array and record literals are allowed when every supplied element
or field is constant. Existing constant declaration order and type rules still
apply. A constant initializer does not make a variable immutable; use `CONST`
for that. Declarations without an initializer retain normal default values.

Function calls are never allowed in module-level initializers, including pure
user functions and built-in or member functions. Reading a mutable variable,
an array element, or a runtime property such as `Session.User.Name` is also
forbidden. This is checked before optimization, so multiplying a forbidden
expression by zero does not make it valid.

The rule applies to explicit modules and implicit source-library modules. It
does not restrict initializers inside functions or procedures, or ordinary
application globals. Runtime setup belongs in a routine the application calls
explicitly, such as `MyModule.Initialize(...)`; no routine is called
automatically because of its name or an import.

One source file defines at most one module. Module and alias names are single PPL
identifiers. A package may contain ordinary application sources and module sources
together.

### Source libraries

Packages can include modules from other PPL packages through path or Git
dependencies in `ppl.toml`. A path is relative to the manifest containing the
dependency:

```toml
[dependencies]
terminal-ui = { path = "../terminal-ui" }
```

Git dependencies can follow the repository's default branch or select exactly
one revision, branch or tag:

```toml
[dependencies]
common = { git = "https://example.invalid/common-ppl.git", rev = "0123456789abcdef" }
widgets = { git = "https://example.invalid/widgets-ppl.git", branch = "main" }
themes = { git = "https://example.invalid/themes-ppl.git", tag = "v1.2.0" }
```

Each dependency must have a `ppl.toml` at its package root and sources below its
`src` directory. Dependencies may have dependencies of their own. Git packages
are checked out below `target/ppl-dependencies/git`; revision and tag checkouts
are reused, while moving branches are refreshed when dependencies are resolved.
The `git` executable must be available to the compiler and language server.

Plain library sources are grouped into an implicit module named after the
dependency entry. `AS` gives that module a source-local name in the consuming
package:

```PPL
IMPORT themes AS MyTheme

MyTheme.Apply()
```

This behaves as if the plain sources had been enclosed by `MODULE themes` and
`ENDMODULE`; declarations from all plain source files form one namespace.
`PUBLIC` and `PRIVATE` sections can be used without writing those delimiters.
A library source that declares an explicit `MODULE` keeps that explicit module
instead, allowing one package to provide additional named modules. Because a
library is a module, its sources declare rather than run, and a `;$LANGVERSION`
a library states applies to that library alone. Pin Git dependencies with `rev`
when reproducible builds are required.

## Language version 4.00

4.00 adds syntax and board APIs that do not exist on PCBoard. A runtime 4.00 PPE
therefore targets Icy Board rather than the original board.

### Functions and procedures as parameters

```PPL
PROCEDURE Apply(PROCEDURE action(), FUNCTION check(INTEGER n) BOOLEAN)
	IF check(1) action()
ENDPROC
```

The compiler checks routine kind, parameter types and dimensions, `VAR` flags
and function return type including array rank, also for nested callback
signatures. For example, `FUNCTION read() INTEGER[]` declares a vector-returning
callback; `INTEGER[,]` and `INTEGER[,,]` declare matrix and cube results.
A routine parameter is callable and can be passed on
to another routine. The callable reference is stored in the PPE, so it needs
runtime 4.00.

### Blocks and program exit

```PPL
BEGIN
	IF !HasAccess() STOP
	PRINTLN "Welcome"
	EXIT
END
```

`BEGIN ... END` is a real block and marks the main body without `;$USEFUNCS`.
`END` only closes a block; `EXIT` performs the normal program termination that
`END` represented in old source. `STOP` remains the aborting form.

### User-defined records

```PPL
TYPE Point
	INTEGER X, Y
ENDTYPE

TYPE Line
	Point Start
	Point Finish
ENDTYPE

Point origin = Point { X = 0, Y = 0 }
Line axis
axis.Start = origin
axis.Finish.Y = 10
```

Records are nominal values. Fields can contain a previously declared record,
record variables can be arrays, member chains can be read or assigned, and
routine parameters and return values retain the exact record type. Equality is
defined between individual records of the same type when every field supports
equality; arithmetic and ordering are not. Fields can also be one-, two- or three-dimensional arrays, including
arrays of a previously declared record:

```PPL
TYPE BoardMap
	STRING Labels(10, 20)
	Point Positions(100)
ENDTYPE

BoardMap map
map.Labels(2, 3) = "Lobby"
map.Positions(4).X = 12
```

Array fields are part of a record value: assignment copies their contents and
record equality compares them. Explicit bounds are fixed by the `TYPE` declaration;
`REDIM map.Labels, ...` and `map.Labels.Redim(...)` are compile errors.
They otherwise have the read-only array surface: `map.Labels.Len(1)` reports the
number of elements in that dimension and `FOREACH label IN map.Labels` walks every element. A whole field may
be assigned from another field only when element type, rank and all bounds match;
use an index whenever a scalar value is required.

The PPE must store each record layout, so any use of `TYPE` requires runtime
4.00. Field and type names are stored only with `pplc --debug`; without that
optional data the decompiler invents names for them.

#### Dynamic and host-object fields

The runtime-400 `TYPE` section stores dynamic field shapes and host-object
field types alongside fixed value fields. These layouts can be compiled to
PPE files and loaded again. Host types bind by qualified name and signature;
live resources themselves are not serialized into the program.

- `INTEGER Values[]`, `STRING Grid[,]` and `Point Cells[,,]` declare empty
	dynamic fields with a fixed element type and rank. Assignments may change
	their bounds; `REDIM` and `.Redim(...)` allocate fresh default elements, as
	for ordinary PPL arrays. They do not preserve the previous contents.
- Existing host types can be fields and array elements. Record copies retain
	the host object's existing snapshot, live-view or shared-resource behavior;
	embedding an object grants no additional write access.
- Ordinary record and array data has copy-on-write value semantics: changing
	a nested field in a copy leaves the original data unchanged. Host state is
	not deep-copied. Use `VAR` for checked copy-back through record field paths.
- Fresh records, partial record literals and routine-local defaults contain
	empty dynamic fields and typed empty host values. Empty resources have
	`Valid = FALSE`; a blank controller does not silently attach to the live
	session. Obtain live controllers through the documented providers.
- `AUDIO` and `SURFACE` compare by allocation identity, including when held
	inside a record. Two empty resources of the same type compare equal. Other
	host types do not gain implicit equality: comparisons involving them or
	containing records are compiler errors. `CONTACT` retains value equality.
- Direct and indirect recursive record types remain forbidden, including
	recursion through dynamic arrays. No pointers or recursive types are added.

### Text, bytes and literal encoding

Ordinary `"..."` literals are Unicode text, not binary data. `STRING` and
`BIGSTR` hold Unicode scalar values (code points); no automatic Unicode
normalization is performed. Text operations count these values, not UTF-8
bytes, grapheme clusters (user-perceived characters), or terminal cells.

| Text | Code points | UTF-8 bytes |
| :--- | ---: | ---: |
| `€` | 1 | 3 |
| `界` | 1 | 3 |
| `e` followed by U+0301 (combining acute accent) | 2 | 3 |
| U+1F600 (a non-BMP character) | 1 | 4 |

The decomposed `e` plus U+0301 and the single code point `é` are different
strings under ordinal equality. `Reverse()` reverses code points, so it can
separate a combining mark from its base. `PadLeft()` and `PadRight()` pad to a
code point count, not a terminal width. Display width depends on terminal
handling of wide, combining and other Unicode sequences; `.Len()` is not a
layout measurement.

`BYTES` holds raw bytes. `TOBYTES(text)` encodes UTF-8; `bytes.ToString()` decodes
strict UTF-8, returning an empty string and `ErrKind.String` / `ErrCode.Format`
on invalid input. A leading UTF-8 BOM is dropped. It does not guess CP437 or
substitute replacement characters.
Numeric `TOBYTES` conversions retain their fixed-width little-endian format.

**Text read from files in runtime 400.** `FGET`, `FDGET`, `FGETREC`, `FREAD` and `FDREAD`
into a string variable decode a file as UTF-8 when it starts with a BOM or when
the text before the first NUL or Ctrl-Z is valid UTF-8; anything else is CP437.
The BOM is not part of the result. `FREAD` keeps the bytes from a Ctrl-Z on
(for example a SAUCE record) as CP437, so `text.Find(CHR(26))` still finds the
end of the text. `FREAD` decides for each call: a multi-byte character split
between two reads makes both parts read as CP437, so read text files in one
piece or with `FGET`. Below runtime 400 `FGET` recognizes UTF-8 only by its BOM
and `FREAD` always reads CP437, as PCBoard-era PPEs that read CP437 fields expect.

**Stored literal encoding follows the PPE target runtime, not the source
language version.** Below runtime 400 the existing CP437 format is unchanged.
Runtime 400 stores literals as strict UTF-8 without a BOM in the `CONS`
section. Each payload has a `u32` byte length and no final NUL; embedded NULs
are preserved. The legacy 65,534-byte literal limit does not apply to this
container. Its [section and file budgets](ppe_format.md#limits) still apply
to compiled programs, independently of `STRING` values built at runtime.

**Recompile old 400-beta PPEs written in the legacy container.** They are
rejected even when their literals contain only ASCII. New 400 files start
with `ICYPPE\0\0`; there is no heuristic fallback to the old beta encoding.
Malformed UTF-8 and truncated literal payloads are rejected.

Stored text encoding is independent of terminal encoding. UTF-8 caller
connections receive UTF-8. At an actual CP437 output boundary, including the
sysop monitor, each unrepresentable code point becomes `.`; the stored string
is unchanged. Virtual CP437 screens track the same substituted output.

### String members

At language 400 `STRING` is the string type and is not length-limited, so it is
used throughout. It has its own PPE type ID, separate from classic `STRING` and
`BIGSTR`. `BIGSTR` remains a deprecated legacy type limited to 2048 Unicode
code points; the compiler warns when it is written at 400.

`STRING` values expose their common operations as members. This is the same
operation as the classic global function where one exists, written with the
value first:

```PPL
STRING text = "  one,two,two  "

PRINTLN text.Len()
PRINTLN text.Find("two")
PRINTLN text.Find("two", 7)
PRINTLN text.FindLast("two")
PRINTLN text.Contains("one")
PRINTLN text.Count("two")
PRINTLN text.Trim().ToUpper().Replace("TWO", "THREE")
```

| Member | Returns | Meaning |
| :--- | :--- | :--- |
| `Len()` | `INTEGER` | Number of Unicode code points (scalar values) |
| `Find(search [, start [, comparison]])` | `INTEGER` | First match at or after `start` |
| `FindLast(search [, start [, comparison]])` | `INTEGER` | Last match at or before `start` |
| `Contains(search [, comparison])` | `BOOLEAN` | Whether a non-empty search string occurs |
| `StartsWith(prefix [, comparison])`, `EndsWith(suffix [, comparison])` | `BOOLEAN` | Prefix or suffix test |
| `Count(search [, comparison])` | `INTEGER` | Non-overlapping occurrence count |
| `Equals(other [, comparison])` | `BOOLEAN` | String equality |
| `Replace(search, replacement)` | `STRING` | Replace every substring match |
| `Substring(start, length)` | `STRING` | Substring of `length` characters from zero-based `start` |
| `Left(count)`, `Right(count)` | `STRING` | Leftmost or rightmost `count` characters |
| `Trim([characters])` | `STRING` | Trim whitespace, or the supplied characters, at both ends |
| `TrimStart([characters])`, `TrimEnd([characters])` | `STRING` | Trim one end |
| `ToUpper()`, `ToLower()` | `STRING` | Change case |
| `PadLeft(width [, char])`, `PadRight(width [, char])` | `STRING` | Pad with a space, or `char`, up to `width`; unchanged if already that long |
| `Remove(start, length)` | `STRING` | Delete `length` characters from zero-based `start` |
| `Insert(index, value)` | `STRING` | Insert `value` at zero-based `index` |
| `Reverse()` | `STRING` | Reverse the characters |
| `ToInt([base])` | `INTEGER` | Parse as an integer, base 10 by default (2-36); `0` if invalid |
| `ToMixedCase()` | `STRING` | Title-case each word |
| `StripATX()` | `STRING` | Remove `@X` color codes |

Positions in the PPL 400 member API are zero-based Unicode code point positions;
`-1` means no match. Searches are case-sensitive. An empty search string is not
considered a match and has a count of zero. `Find` and `FindLast` are the
zero-based member forms of the classic `INSTR` and `INSTRR`, which remain 1-based
and return zero when no match is found. `Substring` is the zero-based member
alternative to the 1-based classic `MID`; `Left` and `Right` are count-based and behave
exactly like the classic functions. `Remove` and `Insert` use the same
zero-based positions. `ToInt` is the member form of the classic `S2I`. A single
character is also reachable through zero-based indexing (`text[0]`).

For member calls, a declared variable or constant takes precedence over a
built-in board type with the same name (case-insensitively). For example, after
`STRING msg = "hello"`, both `msg.Left(1)` and `LEFT(msg, 1)` return `"h"`;
the receiver is the string variable, not the `MSG` board type.
Likewise, a variable named `len` is a value in `len.Left(1)`, not a call to
the predefined `LEN` function. String and byte member calls with missing or
excess arguments are compilation errors, including their static forms.

`Substring` retains `MID`'s padding rule: it returns the requested positive
number of code points, using spaces for positions outside the text. A
non-positive length returns an empty string. Indexing outside the text returns
an empty string; `Insert` clamps its index to the text bounds. `Remove` leaves
the text unchanged for a negative or out-of-range start or non-positive length,
and otherwise removes up to the requested number of code points.

`StringComparison.Ordinal` is the default. Pass
`StringComparison.OrdinalIgnoreCase` as the last argument for Unicode-aware,
case-insensitive searching or equality.

Pure ordinal comparisons preserve an earlier `Error.Last()` value, both with
the default overload and with explicit `StringComparison.Ordinal`. The fallible
`OrdinalIgnoreCase` operations clear an older error on success, but never an
error raised earlier in the same statement.

The comparison mode does not change overlap semantics: `FindLast` includes
overlapping occurrences and `EndsWith` tests the actual suffix; `Count` counts
non-overlapping occurrences. An insensitive comparison whose compiled literal
exceeds the regex engine's size limit reports `ErrKind.String` /
`ErrCode.Limit` instead of aborting execution. Its fallback is `-1` for
`Find`/`FindLast`, `0` for `Count`, and `FALSE` for the boolean comparisons.

Scalar strings support zero-based Unicode code point indexing in language 400.
`text[0]` returns the first character as a `STRING`; a negative or out-of-range
index returns an empty string. String arrays keep their normal array semantics,
and indexing can be chained: `words[0][0]` reads the first character of the
first string.

Operations that transform text return `STRING`. A language 400 `STRING` has no
length limit, so member chains do not truncate.

Both `text.StripATX()` and classic `STRIPATX(text)` follow the PCBoard rule:
remove only uppercase `@X` followed by two ASCII hex digits (`0-9`, `A-F`,
`a-f`). Incomplete or malformed tokens and other `@` text are preserved.
The classic scanner previously damaged inputs such as `email@` and `a@X1Zb`;
these now remain unchanged, matching the original source. Opcode signatures
and string-storage limits are unchanged. Neither form removes general macros
such as `@CLS@` or ANSI escape sequences; this is not a safe-output filter.

**Text length and terminal cells:** `LEN(text)` and `text.Len()` count Unicode
scalar values, not grapheme clusters or visible terminal columns. `LEFT(text, 1)`
and `text.Substring(0, 1)` select one scalar value. For `a` followed by U+0308
(combining diaeresis), this selects only `a`; `text.Substring(1, 1)` returns the
combining mark alone. These are not cell-aware cropping operations. String
length also does not account for the interpretation of ANSI sequences or ATX
codes during output.

The UTF-8 caller screen and local TUI use grapheme-aware display cells. The
following cases are checked through serialized PPE execution and rendering:

| Input | `LEN` / `Len()` | UTF-8 screen-model cells | CP437 wire text | Local UTF-8 TUI frame |
| :--- | :--- | :--- | :--- | :--- |
| `AB` | 2 | 2 | `AB` | `AB` |
| `äö` | 2 | 2 | `äö` (bytes 84/94 hex) | `äö` |
| `ä` (U+00E4) | 1 | 1 | `ä` (byte 84 hex) | `ä` |
| `a` + U+0308 | 2 | 1 | `a.` | One combined grapheme in one cell |
| U+754C U+96EA (CJK) | 2 | 4 | `..` | Two wide graphemes, two cells each |

UTF-8 output preserves the original input scalars without normalization. CP437
output substitutes `.` for unmappable scalars and retains its one-cell layout.
The UTF-8 caller screen and local terminal use the opt-in Unicode cell model
from `icy_tools` revision `588230b0`; the TUI renders complete graphemes and
skips their continuation cells. A wide grapheme clipped by the host viewport
is left blank rather than drawn partially. The CP437 sysop mirror and DOS-door
tracking retain the legacy cell mode; their coordinates can differ from a
UTF-8 caller's coordinates.

Tests cover serialized PPE execution, output bytes and screen replay for both
encodings, `SAVESCRN`/`RESTSCRN`, plus the local UTF-8 terminal thread and final
TUI frame. The frame test also executes and reloads a real PPE. Each uses
explicit English/German labels, 80x25 and 132x43 BBS geometries, and samples
inside the screen and at the right edge. The TUI frame test provides two extra
host rows for the status bar. Host-terminal glyphs/fonts and remote clients
were not visually tested; their Unicode widths may differ from this model.
No width/cropping API or change to existing string operations is implied.

**UTF-8 layout contract:** UTF-8 layout uses
display-cell widths instead of one cell per scalar. ASCII and precomposed
umlauts occupy one cell each; `a` followed by U+0308 occupies one cell together;
each of the wide CJK characters above occupies two cells. Combining marks
attached to a base character do not advance the cursor. The BBS screen model,
local terminal parser and final TUI must agree on cursor positions, wrapping
and overwriting.

CP437 mapping and its one-cell layout remain unchanged, including `.` for
unmappable input. Existing string operations remain scalar-based, with no
implicit normalization or new width/cropping API.

The agreed UTF-8 edge-case rules are:

- Combining marks without a base use U+25CC (dotted circle) as a display-only
	carrier in one cell; the original character sequence remains unchanged.
- Ambiguous-width characters use the narrow, one-cell convention regardless
	of the English/German locale.
- Grapheme clusters, including emoji/ZWJ and variation sequences, are handled
	together. Width follows `unicode-width`, not summed scalar widths;
	fully-qualified emoji ZWJ sequences occupy two cells.
- Packet boundaries and separate `PRINT` calls do not split a grapheme.
	Explicit cursor movement or erasing ends attachment to the previously
	output grapheme. SGR color changes allow attachment and keep the base
	character's attributes.
- When a wide grapheme does not fit, automatic wrapping moves it as a whole
	to the next line. With automatic wrapping disabled, a one-cell `.` replaces
	it instead.
- Overwriting or erasing any occupied part of a wide grapheme removes the
	whole grapheme without shifting neighboring text. ANSI DCH still shifts
	neighboring cells; ECH/EL/ED do not.

The display model caps each grapheme at 4096 UTF-8 bytes; further extending
scalars are ignored by the display only, not by the PPE string or wire output.
Classic `SCRTEXT` is unchanged: it reads one stored character per requested
cell, so combining tails are absent and wide continuation cells read as spaces.
It is not a grapheme-preserving screen extraction API. `SAVESCRN`/`RESTSCRN`
preserve the grapheme display through the Unicode snapshot path.
These rules do not establish host-font or remote-client compatibility.

The `STRING` type name also provides operations that do not belong to one value:

```PPL
STRING parts[] = "a,,b,".Split(",")
PRINTLN STRING.Join(parts, "|")
PRINTLN STRING.Repeat("-", 40)

parts = STRING.Split("one:two:three:four", ":", 3)
; parts contains "one", "two", "three:four"
```

`Split` accepts a multi-character separator and retains empty elements. Its
result is a dynamic `STRING[]`. The optional positive limit is the maximum
number of elements, with the unsplit remainder in the last one. A limit of zero
means unlimited. Empty separators and negative limits report `ErrKind.String` /
`ErrCode.Invalid` and return an empty array. Returned arrays may be assigned,
indexed, queried with `Len()` or consumed directly by `FOREACH`.
Both `text.Split(separator, limit)` and `STRING.Split(text, separator, limit)`
evaluate text, separator and limit exactly once, in that order.

`STRING.Join(array, separator)` joins a one-dimensional string array and returns
`STRING`. `STRING.Repeat(value, count)` returns `STRING`; a negative count is an
error and results above 16 MiB report `ErrCode.Limit`.

### Regular expressions

`REGEX` compiles a pattern once and reuses it for matching, capture extraction,
replacement and splitting:

```PPL
REGEX parser = REGEX.Compile("(?P<name>\w+):(?P<value>\d+)")
REGEXMATCH found = parser.Find("score:120")
REGEXMATCH foundAll[]
foundAll = parser.FindAll("score:120 level:4")

IF found.Success THEN
	PRINTLN found.NamedGroup("name"), " = ", found.NamedGroup("value")
ENDIF
```

Static members are `REGEX.Compile(pattern [, options])`, `REGEX.Escape(text)`
and `REGEX.IsValid(pattern [, options])`. A compiled value exposes `Valid`,
`Pattern`, `IsMatch(text [, start])`, `Find(text [, start])`,
`FindAll(text [, start [, limit]]) -> REGEXMATCH[]`,
`Replace(text, replacement [, limit])` and `Split(text [, limit]) -> STRING[]`.

`RegexOptions` members are `None`, `IgnoreCase`, `MultiLine`,
`DotMatchesNewLine`, `IgnoreWhitespace`, `SwapGreed` and `Ascii`. Combine them
with `|` and test them with `&` and `==` (or `!=`). There are only these seven
names; all combinations of their known bits are supported. Like every enum,
`RegexOptions` can also store unknown bits, but the regex API currently rejects
bits outside 0–5 with `ErrKind.Regex` / `ErrCode.Invalid`. No separate flags type
is needed. Matching is Unicode-aware unless `Ascii` is selected.

```PPL
RegexOptions options = RegexOptions.IgnoreCase | RegexOptions.MultiLine
IF (options.Has(RegexOptions.IgnoreCase)) THEN
	PRINTLN "Case-insensitive matching enabled"
ENDIF
```

`options.Has(mask)` tests whether all options in the mask are set, as does
`(options & mask) == mask`;
`(options & mask) != RegexOptions.None` tests whether any are set. Parenthesize
the bitwise expression because comparisons bind more tightly than `&` and `|`.
`options.Has(RegexOptions.None)` is always `TRUE`: an empty mask requires no
bits. Use `options == RegexOptions.None` to test that no options are set.
Positions, match collections and capture groups are zero-based. A missing match
or unmatched capture has start position `-1`. Group zero is the complete match.

`REGEXMATCH` exposes `Success`, `Value`, `Start`, `Length`, `GroupCount`,
`Group(index)`, `NamedGroup(name)`, and corresponding `GroupMatched`,
`GroupStart` and `GroupLength` methods. Named variants use the `Named` prefix.
`FindAll` returns a dynamic `REGEXMATCH[]` array. Access matches with
`matches[index]`; `matches.Len()` reports the number of matches.

`Find`, `IsMatch` and `FindAll` search at or after the zero-based Unicode
code point position `start`, even if it lies inside a match that would have
started earlier. The whole text still supplies the context for anchors and
word boundaries: `start` is not a new beginning for `^`. `FindAll` returns
non-overlapping matches and suppresses an empty match immediately following
the preceding match at the same position. Empty matches advance on Unicode
character boundaries and cannot make iteration stall.

Replacement strings expand `$1` and `$name`. A zero limit means unlimited;
negative limits report `ErrKind.Regex` / `ErrCode.Invalid`. `Split` preserves
empty fields and returns a dynamic `STRING[]`; on failure it returns an empty
array. `FindAll` results are limited to 100,000 matches and replacement output
to 16 MiB.

The engine guarantees linear-time matching and deliberately does not support
look-around or backreferences. Unicode case-insensitive matching does not apply
multi-character folds such as `ß` to `SS`. Invalid patterns return an invalid
`REGEX` value and report through `Error.Last()`.

#### Record file I/O

Records can use an already open file channel in either an editable line format
or a compact binary format. Both formats walk fields in declaration order,
nested records depth-first and fixed arrays in row-major order.

`FPUTREC` writes one physical line per scalar field. `FGETREC` reads exactly the
number of lines the destination record needs, so ordinary text after the record
is left for the next `FGET`:

```PPL
FCREATE 1, "person.txt", O_WR, S_DN
FPUTREC 1, person
FPUTLN 1, "This text documents the record."
FCLOSE 1

FOPEN 1, "person.txt", O_RD, S_DN
FGETREC 1, person
FGET 1, documentation
FCLOSE 1
```

Strings keep one physical line by escaping backslash, carriage return, line
feed and NUL as `\\`, `\r`, `\n` and `\0`. Numeric values use locale-independent
decimal text, booleans use `0` or `1`, and `MSGAREAID` uses `conference,area`.

`FWRITEREC` writes a little-endian `u32` payload length followed by a positional
binary payload. Fixed-width values use their declared widths; `STRING` and
`BIGSTR` use a little-endian `u32` UTF-8 byte length followed by their bytes.
`FREADREC` reads one such frame. Frames are limited to 16 MiB and deliberately
carry no schema fingerprint, so they must be read with the matching record type.

All record reads are transactional. A malformed or truncated input leaves the
destination unchanged and reports through both `FERR(channel)` and
`Error.Last()`. Record I/O supports nested records and fixed arrays, but not
functions, procedures, tables, host objects or dynamic record fields. Unsupported
layouts are rejected even if an offending array is empty, before any record
bytes are read or written. Runtime usability does not imply serializability.

Transactional reading protects the destination value, not a file update or a
multi-node read/modify/write operation. A PPE can put a version header before
its record and reject an unknown version before decoding positional fields.
This is an application convention, not automatic schema migration.

For a single writer, the tested settings example writes to a separate temporary
file in the destination directory, checks errors before closing it, and uses
`RENAME` to publish it without first deleting the previous file. On Linux, the
old file survives the tested creation, write and rename failures and `STOP`
before publication. A stopped run can leave a temporary file behind.
This is not a power-loss durability guarantee: `FFLUSH` currently calls
`File::flush`, not `sync_all` or a directory sync.

**File sharing between nodes:** `FOPEN`, `FCREATE` and `FAPPEND` enforce their
share mode against other PPE file channels in the same BBS process. `S_DN`
denies neither access, `S_DR` denies reading, `S_DW` denies writing, and `S_DB`
denies both. A new open must satisfy both the existing channel's deny mode and
its own deny mode against existing access. An append channel counts as a writer.
Conflicts return immediately through `FERR(channel)` and `Error.Last()`
(`ErrKind.File`, `ErrCode.IO`); the rejected channel stays closed, and a rejected
writer does not truncate the file. No automatic waiting or retry is performed.

Sharing uses file identity rather than just path spelling, including symlink
and hardlink aliases. `FGET` buffering, EOF and reading `FERR` do not release a
channel's share reservation. `FCLOSE` releases it; all channels are closed on
PPE completion, `STOP`, runtime error, disconnect or cancellation of the run.
PPL signatures, constants and positional record formats are unchanged.

For a read/modify/write transaction, all participating PPEs must open the same
stable, separate lock file with `O_RW, S_DB` **before reading the settings**.
Keep that channel open while reading and validating the versioned data,
modifying the record, writing a separate temporary file and publishing it with
`RENAME`. Release the lock only after checking the rename result. After a lock
conflict, retry by acquiring the lock and re-reading the current settings, not
by saving a previously read record. The two-node regression now preserves both
increments (20 to 22).

The lock file remains on disk; its existence is not the lock. Do not delete or
replace it, and do not use the replaceable settings file itself as the lock.
Only PPE channel opens participate in this sharing protocol: direct filesystem
operations such as `DELETE`, `RENAME` or `COPY` do not acquire these reservations.
This is cooperative coordination inside one BBS process, not an OS lock against
external tools, DOS doors, another BBS process or another machine. It adds no
power-loss durability guarantee and no automatic schema migration.

### Board objects

Configured conference, area, directory and door objects are read-only snapshots
rather than custom records. They expose the board configuration without making
a PPE parse Icy Board's TOML files. Other object types can be live handles,
mutable resources or values, as described below. `Board` and `Session` are the way in:
one for what the board is configured to be, one for the call in progress. The
detailed member table follows below.

### Object lifetime and mutability

The label for each built-in object is part of its contract. A **snapshot** does
not change after it is returned, a **live view** reads current board/session
state, a **resource** remains usable until `Free()`/`Release()`/`Shutdown()` or
PPE cleanup, and a **value** is copied like an ordinary PPL value.

| Type | Lifetime | Mutability |
| :--- | :--- | :--- |
| `BOARD` | Snapshot created on first access; its user list is re-read after the PPE changes a user | Read-only; `AddUser()` creates a user |
| `CONFERENCE` | Configured-entry snapshot | Read-only |
| `AREA` | Configured-entry snapshot; message methods perform live I/O | Read-only |
| `DIRECTORY` | Configured-entry snapshot; search/mark operations recheck live permissions | Read-only |
| `FILEENTRY` | Indexed file metadata snapshot | Read-only |
| `FILEPAGE` | Result of one bounded index read; no snapshot across pages | Read-only |
| `DOOR` | Configured-entry snapshot | Read-only |
| `SESSION` | Live view of the active call | Read-only; mutate caller data through `Session.User` |
| `USER` | Live write-through view from `Session.User`; stored record from `Board.AddUser()`/`Board.FindUser()`; snapshot from `Board.Users` | Session user and stored records are writable where documented; `Board.Users` entries are read-only |
| `CONTACT` | Value record copied in contact-array snapshots | Record fields are writable on the local copy |
| `MSG` | Header snapshot; `Text()` loads the current stored body on demand | Read-only |
| `MSGHEADER` | Local header value; `MSG.Header` returns an independent copy | Writable fields; no write-through |
| `TERMINAL` | Live root for the caller's terminal | Read-only properties; methods change terminal state |
| `TERMINFO` | Snapshot of cached capabilities and logical dimensions at each read | Read-only |
| `TERMINPUT` | PPE-owned input controller, released at cleanup | Mutable through methods |
| `EVENT` | Value returned by `Poll()`/`Wait()` | Read-only |
| `GFX` | Caller graphics-session controller | Mutable through `Init()`, `SetPacing()` and `Shutdown()` |
| `SURFACE` | PPE-owned graphics resource until `Free()` or cleanup | Mutable through drawing methods |
| `AUDIO` | PPE-owned channel resource until `Free()` or cleanup | Mutable through playback methods |
| `MARGINS` | Live terminal scrolling-region controller | Mutable through methods |
| `PALETTE` | Live terminal palette controller | Mutable through methods |
| `MACROS` | PPE-owned terminal macro controller | Mutable through methods |
| `HTTP` | Stateless factory/root | Static methods only |
| `HTTPREQUEST` | Shared request state until no PPL value names it | Mutable through `SetQuery()`, `SetHeader()`, `SetText()`, `SetBytes()` and `SetForm()` |
| `HTTPRESPONSE` | Result snapshot from one completed request | Read-only; `Save()` performs output without changing the response |
| `REGEX` | Compiled-pattern value | Read-only |
| `REGEXMATCH` | Match-result value | Read-only |
| `ERROR` | Snapshot returned by `Error.Last()` | Read-only; `Error.Clear()` changes the VM's published error, not an existing snapshot |

### Terminal multimedia

Runtime 4.00 exposes terminal features through the `Terminal` object. The name
stands for the caller's one terminal, so parentheses and a temporary variable
are optional:

```PPL
PRINTLN Terminal.Info.Program
Terminal.BeginUpdate()
DrawScreen()
Terminal.EndUpdate()
```

The bundled [Paint PPE](../ppe/paint/src/paint.pps) exercises these APIs as an
interactive application. Build it with `pplc ppe/paint/ppl.toml --mono`; it uses
English labels and takes no arguments. Arrow keys move the drawing point, Space
draws, Delete/Backspace erases, `1` through `8` select colors, `C` clears, and
`Q`/Escape exits. Graphics also supports freehand mouse strokes, right-button
erasing, and brush sizing with the wheel or `+`/`-`. Toolbar actions are clickable.

Paint automatically falls back to an eight-color ANSI cell canvas when graphics
is unavailable. It retains a bounded image while resizing the visible area:
128 by 64 ANSI cells or 1280 by 1024 RGBA pixels. ANSI is not pixel-equivalent
to graphics, and the backend is selected only at startup. No saving or audio is
included. Automated tests cover ANSI and Sixel output, both mouse coordinate
modes, resizing and cleanup. The user accepted Paint for the
beta; a versioned client-matrix report and the automatically selected JXL path
remain unverified for this PPE.

The root groups the session by responsibility:

| Member | Purpose |
| :--- | :--- |
| `Info` | Cached identity, dimensions and capabilities |
| `Gfx` | Graphics-session state and backend selection |
| `Input` | Keyboard, physical-key and mouse events |
| `Margins` | Vertical and horizontal scrolling regions |
| `Palette` | The 16 DOS colours selected by `COLOR` |
| `Macros` | Terminal-resident DEC macro slots |
| `SetFont(font [, slot])`, `LoadFont(font, file)` | Terminal font selection and uploads |
| `BeginUpdate()`, `EndUpdate()` | Nestable synchronized output |

All operations that can fail update [`Error.Last()`](#errors). A function returning a
resource returns an invalid object on failure, so it is safe to inspect its
`Valid` property before continuing.

#### Graphics

`Terminal.Gfx.Init([backend [, fullscreen]])` starts a graphics session.
`backend` defaults to `GfxBackend.Auto`; explicit choices are `Auto`, `Sixel`
or `Jxl`. `Auto` chooses from the capabilities in `Terminal.Info`.
Fullscreen defaults to `TRUE`.

```PPL
IF !Terminal.Gfx.Init(GfxBackend.Auto) EXIT
IF Terminal.Gfx.Backend = GfxBackend.None EXIT

SURFACE screen = Surface.New(640, 400)
screen.Clear(Rgb(20, 24, 32))
screen.FillRect(20, 20, 100, 40, Rgb(255, 80, 40, 192))
screen.Present()
Terminal.Gfx.Shutdown()
```

`Terminal.Gfx.Backend` reports the selected `GfxBackend`.
`SetPacing(enabled)` controls whether presentation waits for a terminal
acknowledgement before sending another frame. It returns `TRUE` on success and
`FALSE` when no graphics session is active; `Error.Last()` provides the failure
details.

```PPL
IF !Terminal.Gfx.SetPacing(TRUE) PRINTLN Error.Last().Message
```

`Rgb(red, green, blue[, alpha])` returns packed `0xRRGGBBAA`; components clamp
to 0 through 255 and alpha defaults to 255. It is a constant expression.

A surface is created by a static function on its type:

| Static function | Purpose |
| :--- | :--- |
| `Surface.New(width, height)` | Create a transparent surface |
| `Surface.Load(file)` | Decode PNG, JPEG XL or another supported image |

Surface members are:

| Member | Purpose |
| :--- | :--- |
| `Width`, `Height`, `Valid` | Read-only status properties |
| `Clear(color)` | Fill the whole surface |
| `SetPixel(x, y, color)`, `GetPixel(x, y)` | Write or read one pixel |
| `FillRect(x, y, w, h, color)`, `DrawRect(x, y, w, h, color)` | Fill or outline a rectangle in packed RGBA |
| `Blit(source, x, y)`, `BlitRect(source, sx, sy, w, h, x, y)` | Alpha-compose surfaces |
| `Present()`, `PresentAt(column, row)` | Present the surface |
| `PresentRect(sx, sy, w, h[, dx, dy[, dw, dh[, flip]]])` | Present a source rectangle |
| `Pin()`, `Unpin()` | Load or release an immutable JXL client buffer |
| `Free()` | Release the surface |

Copies of a surface share its allocation. After `Free()`, graphics reinitialization
or cleanup, old copies stay invalid: a new surface cannot revive them, even if
its numeric handle is reused. Stale copies cannot draw, present, serve as blit
sources or free a replacement. Comparing two stale copies still compares their
original identity; it does not make either copy valid.

`PresentRect` scaling and `GFX_FLIP_X`/`GFX_FLIP_Y` are JPEG XL features. Sixel
reports `ErrCode.Unsupported` for them.

Surfaces are limited to 2048 by 2048 pixels, 256 simultaneous surfaces and 64
MiB of resident RGBA pixels. Source image files are limited to 32 MiB. Graphics
and sound together may add at most 256 MiB of persistent media per connection.

#### Audio

`Audio.Load(file)` probes the format, uploads it to the caller's SyncTERM cache
and takes an available channel. A cached file is not sent again.

Audio copies share one allocation, not ownership of the channel number forever.
After `Free()` or cleanup, they remain invalid when another sound reuses that
channel and cannot play, stop, change volume or free the replacement.

```PPL
AUDIO music = Audio.Load("music.opus")
IF music.Valid THEN
	IF !music.SetVolume(50) PRINTLN Error.Last().Message
    music.Play(TRUE)
ENDIF
```

| Member | Purpose |
| :--- | :--- |
| `Valid`, `Playing`, `Channel` | Read-only state |
| `SetVolume(percent)` | Set playback volume and return whether it succeeded; failures update `Error.Last()` |
| `Play([loop])`, `Stop()` | Start or stop playback |
| `Fade(targetVolume, durationMs)` | Reach `targetVolume` over `durationMs` |
| `Free()` | Give the channel back |

Volume is a percentage and is clamped to 0 through 100; `Fade` takes the volume
first and the duration second. A duration of zero or less changes the volume at
once instead of over time.

Audio that ends produces `EventKind.Audio` with its channel in `Event.Channel`.
`Audio.StopAll()` flushes every channel the PPE started, and
`Terminal.Info.Audio` says whether the terminal can play anything at all.

#### Input and events

`Terminal.Input` delivers keyboard, mouse, audio-completion and logical-resize
events. Turning mouse or physical key reporting on takes that input over from
classic `INPUT`/`InKey`; `Release()` stops those modes and gives it back, also
discarding pending resize notifications. `Poll()` never blocks.
`Wait(milliseconds)` waits for an event, with zero meaning poll and a negative
value meaning no timeout. Resize needs no input mode and wakes `Wait(-1)` without
a keypress.

```PPL
EVENT event
Terminal.Input.MouseOn(MouseMode.Pixels, MouseTracking.Drag)
Terminal.Input.KeyboardOn()

event = Terminal.Input.Wait(16)
IF event.Kind = EventKind.Key THEN
    IF event.Text = "q" EXIT
ELSEIF event.Kind = EventKind.KeyEdge THEN
    PRINTLN event.ScanCode, " ", event.Pressed
ELSEIF event.Kind = EventKind.Mouse THEN
    PRINTLN event.Action, " ", event.X, ",", event.Y
ELSEIF event.Kind = EventKind.Resize THEN
	TERMINFO current = Terminal.Info
	PRINTLN current.Columns, "x", current.Rows
ENDIF

Terminal.Input.Release()
```

`MouseMode` is `Text` or `Pixels`. `MouseTracking` is `Buttons`, `Drag` or `All`.
`MouseButton` is `None`, `Left`, `Middle`, `Right`, `WheelUp`, `WheelDown`,
`WheelLeft` or `WheelRight`. `MouseAction` is `None`, `Press`, `Release`,
`Motion` or `Wheel`.

`Event.Kind` is an `EventKind`: `None` (0), `Key` (1), `KeyEdge` (2), `Mouse` (3),
`Overflow` (4), `Audio` (5) or `Resize` (6). `Kind` must be checked before reading
kind-specific fields. A dash means
the field has no meaning for that kind and returns its neutral fallback (`0`,
`FALSE`, `""`, `MouseAction.None`, `MouseButton.None`, or `-1` for `Channel`).

| Field | `None` | `Key` | `KeyEdge` | `Mouse` | `Overflow` | `Audio` | `Resize` | Meaning |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `Kind` | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | Event discriminator |
| `Time` | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | Monotonic connection time in milliseconds |
| `Code`, `Text` | — | ✓ | — | — | — | — | — | Translated Unicode/named key code and text |
| `ScanCode` | — | — | ✓ | — | — | — | — | Physical key code |
| `Pressed` | — | ✓ | ✓ | — | — | — | — | `Key` is a press; `KeyEdge` distinguishes press/release |
| `Repeated` | — | — | ✓ | — | — | — | — | Physical-key repeat flag |
| `Action`, `Button` | — | — | — | ✓ | — | — | — | Typed mouse action and changed button |
| `X`, `Y`, `Pixels` | — | — | — | ✓ | — | — | — | Mouse position and cell/pixel coordinate mode |
| `WheelX`, `WheelY` | — | — | — | ✓ | — | — | — | Mouse wheel delta |
| `LeftDown`, `MiddleDown`, `RightDown` | — | — | — | ✓ | — | — | — | Mouse buttons held at the event |
| `Shift`, `Alt`, `Ctrl`, `Meta` | — | ✓ | — | ✓ | — | — | — | Active modifiers supplied by translated keys or mouse reports |
| `Dropped` | — | — | — | — | ✓ | — | — | Number of queue entries lost before this event |
| `Channel` | — | — | — | — | — | ✓ | — | Finished sound channel |

`Resize` has no dimension fields: before delivery, the logical screen and the
`Columns`/`Rows` of a fresh `Terminal.Info` are already current. Stored `TERMINFO`
snapshots remain unchanged. Identical logical sizes do not notify; rapid changes
may coalesce into one notification of the latest size. Resize does not reset the
idle timer or produce keyboard bytes. Pending resize notifications may precede
queued keys, but do not consume or reorder those keys.

Sources currently supported are Telnet NAWS and existing logical ANSI/board
resizes. Positive NAWS reports update the logical size, capped at 132 columns and
60 rows to match the ANSI renderer; raw reported dimensions remain cached
internally. A NAWS report with either dimension zero is ignored. Other transport
resize notifications and pixel-size changes are not implemented by this event.

ANSI navigation keys use `KEY_UP`, `KEY_HOME`, `KEY_PAGE_DOWN` and the other
`KEY_*` constants in `Code`. Printable input uses its Unicode value.
Consecutive unconsumed mouse motion reports are coalesced; press, release, wheel
and key events remain ordered.

### Terminal information

Each `Terminal.Info` read creates an immutable snapshot of cached capabilities
and the current logical text size. Capabilities are populated during connection
setup; `Columns`/`Rows` also track subsequent logical resizes. Reading it never
sends a new terminal query, and stored snapshots do not change.

```PPL
PRINTLN Terminal.Info.Program, " ", Terminal.Info.Columns, "x", Terminal.Info.Rows
IF Terminal.Info.InlineGraphics PRINTLN "Inline JPEG XL available"
```

| Property | Meaning |
| :--- | :--- |
| `Program`, `DeviceAttrs`, `RipVersion`, `Utf8` | Terminal identity and encoding |
| `Columns`, `Rows` | Current logical text dimensions at snapshot creation |
| `CellWidth`, `CellHeight` | Cell dimensions in pixels |
| `ScreenWidth`, `ScreenHeight` | Screen dimensions in pixels, or zero |
| `CTermLevel` | Highest known CTerm-compatible protocol level |
| `Sixel`, `Jxl`, `InlineGraphics` | Graphics capabilities |
| `PixelMouse`, `PhysicalKeys`, `ClientBlit` | Input and client-side drawing capabilities |
| `Audio`, `SynchronizedOutput`, `TerminalMacros` | Output capabilities |

Capability booleans mean confirmed support. Unknown optional DEC modes are still
allowed to receive a standards-compliant request when an operation is tried.

### Synchronized output

`Terminal.BeginUpdate()` and `Terminal.EndUpdate()` wrap a redraw in DEC mode
2026. Calls may nest; only the outer pair emits terminal sequences. Ending an
inactive update reports `ErrCode.Invalid`. Cleanup ends an update left active by
`STOP`, `EXIT` or an execution error.

### Terminal output macros

`Terminal.Macros` manages 64 DEC macro slots numbered 0 through 63:

```PPL
Terminal.Macros.BeginRecord(0)
COLOR @X1F
PRINT "Reusable heading"
Terminal.Macros.EndRecord()
Terminal.Macros.Play(0)
Terminal.Macros.Delete(0)
```

`Recording` is read-only. `DeleteAll()` deletes every slot this PPE defined.
Definitions use hex encoding and may contain arbitrary
ANSI, OSC, DCS, UTF-8 and control bytes. A completed macro may be played while
another is recorded. Cleanup finishes an open recording, plays it so output is
not lost, and removes the PPE's definitions.

### Text margins

`Terminal.Margins` exposes DEC's independent vertical and horizontal regions.
Coordinates are 1-based and inclusive.

```PPL
Terminal.Margins.SetVertical(5, 18)
Terminal.Margins.SetHorizontal(18, 63)
PRINTLN Terminal.Margins.Top, "-", Terminal.Margins.Bottom
Terminal.Margins.ResetAll()
```

`Top`, `Bottom`, `Left`, `Right`, `HasVertical` and `HasHorizontal` report the
current virtual-screen state. `ResetVertical()` and `ResetHorizontal()` reset one
axis; `ResetAll()` restores both. PPE cleanup independently remembers whether the
PPE changed margins, so a caller is restored even if the virtual screen and
physical terminal disagree.

A non-positive start coordinate or an end coordinate that is not greater than
the start is rejected with `FALSE` and `ErrKind.Term` / `ErrCode.Invalid`.
Successful set/reset operations clear an older error. These failures also
enter an installed `ON ERROR` handler.

### Fonts

`Terminal.SetFont(font)` selects a font for every attribute class, which is what
changing *the* font means. `Terminal.SetFont(font, slot)` selects it for one
class, 0 through 3. `Terminal.LoadFont(font, file)` uploads PSF1, PSF2, YAFF or
size-recognised raw data into writable font numbers 43 through 255.

A terminal does not report which font a class is using, so there is nothing to
read back and these are calls rather than an object.

```PPL
Terminal.LoadFont(43, "topaz.psf")
IF Error.Last().OK Terminal.SetFont(43)
```

### Palette colors

`Terminal.Palette` changes the 16 DOS colours used by `COLOR`:

```PPL
Terminal.Palette.Set(1, Rgb(0, 64, 255))
Terminal.Palette.Reset(1)
Terminal.Palette.ResetAll()
```

Packed alpha is ignored and `Rgb()` clamps its components, so only an invalid
colour number reports `ErrCode.Invalid`; sessions without ANSI report
`ErrCode.Unavailable`.

### Errors

`Error.Last()` answers with an `ERROR` describing the last operation that could fail.
It reads the same whichever part of the board failed, so one piece of code can
handle a file, a font, a sound or a picture going wrong.

```PPL
Terminal.LoadFont(43, "topaz.psf")
IF (!Error.Last().OK) THEN
	PrintLn "Sorry: ", Error.Last().Message
ENDIF
```

| Member | Purpose |
| :--- | :--- |
| `OK` | `TRUE` while nothing has gone wrong |
| `Kind` | Which part failed, as an `ErrKind` |
| `Code` | What went wrong, as an `ErrCode` |
| `Message` | Informational English text, meant for a log rather than control flow |
| `Channel` | The file, dBase or sound channel, `-1` when the error has none |

`ErrKind` includes `None`, `File`, `DBase`, `Stack`, `Gfx`, `Font`, `Audio`,
`Term`, `Msg`, `Net`, `User`, `String` and `Regex`. `ErrCode` includes `Ok`,
`Unavailable`, `Invalid`, `Io`, `Format`, `Limit`, `Unsupported`, `Stack`,
`Denied` and `Timeout`. These are open nominal enums; retain a fallback for
unknown values.

Use `Kind` and `Code` when a PPE has to make a decision. `Message` may include
paths and operating-system text, and its wording may change between releases.

A successful fallible operation clears an older error, but cannot clear an
error still pending for the current VM statement. The first pending failure
wins over later failures, including those in nested function evaluation.
Later operands and their side effects still run; there is no rollback.
`Error.Clear()` explicitly clears both the published error and pending handler
dispatch. The value is a copy, so a PPE can keep one while it carries on:

```PPL
ERROR failed = Error.Last()
```

`FERR` and `DERR` are unchanged, including that `FERR` clears itself when read
and that `FGET` or `FREAD` reaching the end of a file raises it. Reaching the end
is not an error, so it leaves `Error.Last().OK` true and never reaches an
`ON ERROR` handler.

A search with no match or an empty handle's `Valid = FALSE` is likewise a
normal result. Trying to operate on an invalid resource is a failure. With no
handler installed, operational failures remain available through `Error.Last()`
and execution continues; they do not automatically become fatal errors.

Which member reports that depends on what is being asked, and the three are not
interchangeable:

| Member | Question | Where |
| :--- | :--- | :--- |
| `Valid` | Does this handle refer to something that exists? | Objects reached by number, index or lookup |
| `OK` | Was the answer itself good? | `ERROR`, and `HTTPRESPONSE` alongside `Valid` |
| `Success` | Did the search hit? | `REGEXMATCH` |

Objects a PPE simply has, such as `Board`, `Session` and `Terminal`, carry none
of them: no lookup happened that could have failed. An operation that either
works or does not returns `BOOLEAN` and leaves the detail in `Error.Last()`.

### ON ERROR

`ON ERROR` says where a failed operation sends the program. It may be written as
one word, `ONERROR`. GOSUB and procedure handlers stay armed; GOTO is disarmed
before the jump because its cleanup path has no natural return boundary.
The setting is VM-wide, not routine-local: returning from a routine that changed
the handler does not restore the previous setting. A nested PPE has its own VM.

| Form | What it does |
| :--- | :--- |
| `ON ERROR GOTO label` | Jumps, and stays there - for cleaning up and ending |
| `ON ERROR GOSUB label` | Calls, and `RETURN` carries on after the failed statement |
| `ON ERROR Handler` | Calls a `PROCEDURE`, then carries on the same way |
| `ON ERROR OFF` | Back to checking `Error.Last()` by hand |

```PPL
DECLARE PROCEDURE Complain(ERROR e)

ON ERROR Complain
Terminal.LoadFont(43, "topaz.psf")
PrintLn "still running"

PROCEDURE Complain(ERROR e)
	PrintLn "Sorry: ", e.Message
ENDPROC
```

A handler procedure takes the error or takes nothing at all; a `VAR` parameter is
refused, because there is no variable behind an error to write back to. A
failure inside the handler is recorded but does not call the handler again.

`ON ERROR` handles operational failures reported by PPL APIs. A malformed PPE,
an invalid VM instruction, or a disconnected session is fatal to execution and
does not enter a handler.

Dispatch occurs after the invoking VM instruction completes, not at an inner
function's statement boundary. Thus an assignment receives its result before
its handler runs. A procedure-call instruction evaluates arguments and installs
the call frame before dispatch; a returning handler resumes at the procedure
body, and normal `VAR` copy-back occurs when that procedure returns. Structured
source statements may lower to several VM instructions. Fatal failures abort
execution without waiting for this operational-error boundary.

`ON ERROR` also catches the checked call-stack limit, which lets runaway
recursion report an operational `Stack` error instead of corrupting the VM.

### PPE cleanup

The BBS releases session-owned PPE resources when the outermost PPE finishes,
including ordinary completion, `EXIT`, `STOP`, fatal execution failure and a
detected disconnect. Nested PPE return and ordinary routine return do not release
the parent's resources. Cleanup releases input modes and events, graphics,
audio, terminal macros, synchronized updates and changed margins. PPE parameters
are cleared even when loading, execution or diagnostic output fails.

Terminal reset output is best-effort. Local cleanup continues after send
failures, but a disconnected terminal cannot be guaranteed to receive reset
sequences. Both caller-color restorations are attempted. An existing execution
or loading error remains the primary diagnostic if restoration or error display
also fails; successfully reported PPE failures retain the existing `FALSE`
completion result.

Detected input EOF ends timed and indefinite event waits and bypasses
`ON ERROR`; no later VM instruction runs. These guarantees apply to normal
asynchronous completion and detected session failures, not process crashes,
forced future cancellation or an undetected dead connection. Cleanup does not
execute user-defined handlers after a fatal VM failure.

`TRY ... CATCH ... FINALLY ... ENDTRY` is desired future work, deliberately
postponed while the PPL 400 release plan is completed. `DEFER` is also postponed.
Neither construct is available in this release step; `ON ERROR` remains supported.

> **Note:** icy_term does not read the slot argument yet, so a font it accepts
> applies regardless of which slot was named. SyncTERM uses the slot as written.

## Runtime 4.00

Runtime 4.00 uses a separate, sectioned container with strict UTF-8 literals,
record and enum metadata, callable references, short-circuit expressions and
host imports bound by name and signature. It supports optional Zstd compression,
debug names and content identity; it is not an encrypted PCBoard container.

Most language-350 syntax lowers to classic instructions, but nominal enum
storage and explicit enum conversions require runtime 400. Language-400 APIs
and records also require runtime 400. See the
[format specification](ppe_format.md#runtime-400-container) for its limits and
the recompile requirement for old beta files.

For the full rules, limits, diagnostics and compatibility breaks, see
[PPL](ppl.md#the-ppl-40-language). The sections below are the library and
declaration reference.

## `AreaId()` Function (4.00)

### Function
Returns the value for conference/message area. This is used for all message releated functions
to make them compatible with icy board message areas without breaking old code. Code that isn't
message area just works in icy board. But with icy board it's possible to specify a 
(non current) message area in all message related calls.

### Syntax
`AreaId(conf, area)`

`conf`      An integer expression stating the conference number of the message base.

`area`      An integer expression stating the message area of the message base.
            Areas are numbered from 1, the same number `Area.Number` reports and
            the `AREA` command takes. 0 also means the first area.

### Returns
`MessageAreaID`   Combined Value of conference/message area

This is a pair, not a message number or an existence check. Printing or
converting `AreaId(7, 1)` to a string yields `7,1`, regardless of whether that
area exists. `AreaId(7, 0)` yields `7,1` as well. Pass the value to
message-related functions to address the area; a plain conference number
addresses its first area. The read-only integer properties `.Conference` and
`.Area` access the two components, for example `AreaId(7, 1).Conference` is `7`.

## Board objects (4.00)

`Board.Conferences[index]` returns a read-only `CONFERENCE` snapshot, and
`Session.Conference` the one the caller is in. An index no conference has returns
an empty conference object, so its properties can still be read.

| Conference member | Type | Description |
| :--- | :--- | :--- |
| `Name` | `STRING` | Conference name |
| `Number` | `INTEGER` | The number the conference was fetched under |
| `Valid` | `BOOLEAN` | Whether the requested conference exists |
| `IsPublic` | `BOOLEAN` | Whether the conference is configured as public |
| `IsReadOnly` | `BOOLEAN` | Whether messages may only be read |
| `AllowAliases` | `BOOLEAN` | Whether a caller may post under an alias |
| `EchoMail` | `BOOLEAN` | Whether mail written here is echoed |
| `AutoRejoin` | `BOOLEAN` | Whether a caller is rejoined here on the next call |
| `PrivateUploads` | `BOOLEAN` | Whether uploads go to the private area |
| `Password` | `PASSWORD` | The password needed to join |
| `Directories` | `DIRECTORY[]` | The file directories of the conference |
| `Areas` | `AREA[]` | The message areas of the conference |
| `Doors` | `DOOR[]` | The doors of the conference |
| `Bulletins` | `BULLETIN[]` | The configured bulletins, in their configured order |
| `NewsFile` | `STRING` | Configured news display-file path, empty when none is configured |
| `IntroFile` | `STRING` | Configured introduction display-file path, empty when none is configured |
| `Surveys` | `SURVEY[]` | The configured surveys, in their configured order |
| `HasAccess()` | `BOOLEAN` | Whether the current caller can join the conference |
| `CanPost()` | `BOOLEAN` | Whether the current caller may write a message |
| `CanAttach()` | `BOOLEAN` | Whether the current caller may attach a file |

| Area member | Type | Description |
| :--- | :--- | :--- |
| `Name`, `Valid` | | Name and whether it exists |
| `Number` | `INTEGER` | One-based number, as the `AREA` command and `AreaId` take it; 0 when the area does not exist |
| `IsReadOnly` | `BOOLEAN` | Whether messages may only be read |
| `AllowAliases` | `BOOLEAN` | Whether a caller may post under an alias |
| `QwkName` | `STRING` | The name this area carries in a QWK packet |
| `EchoTag` | `STRING` | The FTN tag, empty when the area is local |
| `EchoOrigin` | `STRING` | The origin line, empty when the board wide one applies |
| `HasAccess()` | `BOOLEAN` | Whether the current caller may list it |
| `CanEnter()` | `BOOLEAN` | Whether the current caller may join it |
| `CanAttach()` | `BOOLEAN` | Whether the current caller may save an attachment |
| `LowMsg()`, `HighMsg()` | `LONG` | The numbers its messages run between, zero when there are none |
| `Read(number)` | `MSG` | The message with that number |
| `Find(field, text [, start])` | `MSG` | The first message at or after `start` whose field contains `text` |

| Directory member | Type | Description |
| :--- | :--- | :--- |
| `Name`, `Valid` | | Name and whether it exists |
| `Number` | `INTEGER` | One-based number, as the `F` command takes it; 0 when the directory does not exist |
| `Path` | `STRING` | Where the files are kept |
| `IsFree` | `BOOLEAN` | Whether downloads here cost no time or bytes |
| `HasNewFiles` | `BOOLEAN` | Whether the directory is flagged as having new files |
| `Password` | `PASSWORD` | The password needed to reach it |
| `HasAccess()` | `BOOLEAN` | Whether the current caller may list it |
| `CanDownload()` | `BOOLEAN` | Whether the current caller may download from it |
| `Find(text [, after [, limit]])` | `FILEPAGE` | Read a bounded page of indexed files matching a literal substring |
| `Flag(fileName)` | `BOOLEAN` | Add this directory's exact indexed file to the session download batch; no transfer |

| Door member | Type | Description |
| :--- | :--- | :--- |
| `Name`, `Number`, `Valid` | | Name, the number it was fetched under, and whether it exists |
| `Description` | `STRING` | Door description |
| `Path` | `STRING` | What the door runs |
| `Password` | `PASSWORD` | The password needed to open it |
| `HasAccess()` | `BOOLEAN` | Whether the current caller can open it |

Every board object reports the number it was fetched under, so a listing can
name what a caller has to type.

`HasAccess()` is always the question a *listing* asks. What a caller may then do
is asked separately - `CanPost()`, `CanEnter()`, `CanAttach()`, `CanDownload()` -
because seeing a conference and writing in it are configured apart.

`HighMsg()` and `LowMsg()` read the message base to answer, which is why they
are calls rather than properties.

A password has the runtime-only `PASSWORD` type: it can be compared with a
string, but converting or printing it produces `******` rather than the secret.
A listing can therefore say *that* a conference, directory or door is locked
without saying what unlocks it:

```PPL
CONFERENCE conf = Board.Conferences[0]

IF conf.Password <> "" PRINTLN conf.Name, " needs a password"
```

### Bulletins and News (4.00)

`Conference.Bulletins` returns an ordinary read-only array snapshot, available
from both `Board.Conferences[index]` and `Session.Conference`.

| Bulletin member | Type | Description |
| :--- | :--- | :--- |
| `Number` | `INTEGER` | Zero-based index; add one for the native BBS bulletin number |
| `Valid` | `BOOLEAN` | Whether this is a configured entry, not whether its file exists |
| `Path` | `STRING` | Configured display-file path |
| `HasAccess()` | `BOOLEAN` | Checks the current session against the snapshot's conference and bulletin security rules |

An absent bulletin list is an empty array. An out-of-range index returns an
invalid bulletin with an empty path and `HasAccess() = FALSE`. Paths and entries
are not automatically filtered by access. `HasAccess()` does not check file
existence or command-level permissions; the PPE controls access to its own UI.

News are one display file per conference, not a separate article collection.
`NewsFile` reads only the configured path, with an empty string for an
unconfigured or invalid conference. Reading either property performs no file I/O
and does not change the caller's conference or read timestamps. Use the existing
`DISPFILE` statement for normal BBS display-file processing, including encoding,
display variants, macros and paging:

```PPL
CONFERENCE conf = Session.Conference
BULLETIN item

FOREACH item IN conf.Bulletins
	IF item.HasAccess() DISPFILE item.Path, 0
ENDFOREACH

IF conf.HasAccess() THEN
	IF conf.NewsFile <> "" DISPFILE conf.NewsFile, 0
ENDIF
```

These are read-only interfaces; they do not modify or save configuration.

### Introduction and Surveys (4.00)

`Conference.IntroFile` is the configured introduction display-file path, with
an empty string for an unconfigured or invalid conference. Like `NewsFile`,
reading it performs no file I/O. Check `conf.HasAccess()` before displaying it
with `DISPFILE conf.IntroFile, 0`.

`Conference.Surveys` is an ordinary read-only array snapshot, available from
both `Board.Conferences[index]` and `Session.Conference`, like `Bulletins`.

| Survey member | Type | Description |
| :--- | :--- | :--- |
| `Number` | `INTEGER` | Zero-based index; add one for the native BBS S menu |
| `Valid` | `BOOLEAN` | Whether this is a configured entry, not whether its files exist |
| `Path` | `STRING` | Configured questionnaire-file path |
| `AnswerFile` | `STRING` | Configured answer-file path, not the answers themselves |
| `HasAccess()` | `BOOLEAN` | Checks the current session against the snapshot's conference and survey security rules |

An absent list is an empty array. An out-of-range index returns an invalid
survey with empty paths and `HasAccess() = FALSE`. Entries are not automatically
filtered; the PPE must check access before offering them. As with bulletins,
the check does not test file existence or command-level permissions.

For an entry from the **current session conference**, `QUEST item.Number`
starts the existing questionnaire workflow. `QUEST` uses the current conference,
not the conference from which an arbitrary saved survey snapshot was obtained.
The read-only properties never read or change answers; explicitly running
`QUEST` may collect and append answers under the existing BBS rules. `DISPFILE`
only displays a file and does not interpret questionnaire prompts.

This exposes the existing IcyBoard questionnaires, not a fully PCBoard-compatible
interpreter. Currently IcyBoard separates the introduction at a line beginning
with `*****`, while PCBoard consumes five header lines. A missing answer file
currently causes display-only behavior instead of creating the answer file.
PCBoard's semicolon text lines and `%`/`!` questionnaire directives are not
handled equivalently. `QUEST` currently indexes from zero in IcyBoard, whereas
PCBoard uses one-based questionnaire numbers. This read-only API does not change
those interpreter behaviors.

```PPL
CONFERENCE conf = Session.Conference
IF conf.HasAccess() THEN
	IF conf.IntroFile <> "" DISPFILE conf.IntroFile, 0
ENDIF

SURVEY item = conf.Surveys[0]
IF item.HasAccess() QUEST item.Number
```

### Filebase Search (4.00)

`Directory.Find(text [, after [, limit]])` reads the existing filebase index,
not a filesystem glob. It returns a read-only `FILEPAGE`. `after` defaults to
zero and is an exclusive row-ID cursor; `limit` defaults to 15 and must be in
`1..100`. Results follow ascending filebase row ID, not filename or configured
display sort order. `Directory.Number` is the one-based number the BBS `F`
command accepts.

| FILEPAGE member | Type | Description |
| :--- | :--- | :--- |
| `Valid` | `BOOLEAN` | The read succeeded, including a successful empty page |
| `Entries` | `FILEENTRY[]` | At most `limit` independent, read-only entry snapshots |
| `NextAfter` | `LONG` | Cursor for the next call with the same directory and query |
| `HasMore` | `BOOLEAN` | More index rows remain, not necessarily more matching files |

| FILEENTRY member | Type | Description |
| :--- | :--- | :--- |
| `Valid` | `BOOLEAN` | This snapshot contains an entry |
| `Id` | `LONG` | Filebase row ID, local to this directory |
| `Name` | `STRING` | Basename, without a filesystem path |
| `Description` | `STRING` | Stored UTF-8 description, at most 16,384 bytes |
| `Size` | `LONG` | Indexed file size in bytes, including sizes above 2 GiB |
| `Date` | `DATE` | Indexed modification date in UTC |
| `DescriptionTruncated` | `BOOLEAN` | The description was shortened at a UTF-8 boundary |

Strings are unbounded PPL400 strings subject to the stated API limits. An
uninitialized entry/page has `Valid=FALSE`, empty strings/arrays and zero numeric
fields. Assigning entry or page properties is not supported.

The search is a Unicode-lowercased literal substring over the filename and the
returned description prefix; it has no wildcard or regular-expression syntax.
An empty string matches all eligible entries. The query is limited to 1,024
UTF-8 bytes. Each call examines at most 1,024 index rows and holds only a bounded
page in memory. A page can therefore be empty while `HasMore=TRUE`; always use
`NextAfter` to continue. Each page sees a current database read, not a snapshot
across calls. Restart at zero after changing the query or directory, or after
rebuilding the index. Edits and additions between calls may change later results.

```PPL
DIRECTORY directory = Session.Directory
LONG after = 0
FILEENTRY entry
WHILE TRUE DO
	FILEPAGE page = directory.Find("tools", after, 15)
	ERROR failure = Error.Last()
	IF !page.Valid THEN
		PRINTLN failure.Message
		BREAK
	ENDIF
	FOREACH entry IN page.Entries
		PRINTLN entry.Size, " bytes, ", entry.Date
	ENDFOREACH
	IF !page.HasMore BREAK
	after = page.NextAfter
ENDWHILE
```

The runtime rechecks the current conference and directory listing security for
every search. Deleted rows, missing files, directories, symlinks and unsafe
basenames are skipped. Download permission remains a separate check; a visible
entry does not authorize a transfer. Display names and descriptions as literal
text, not executable BBS macros, and sanitize control characters as appropriate
for the chosen terminal renderer.

This API does not initialize an index, rescan directories, extract archive
descriptions, update download counters, or modify files. The normal filebase
maintenance tools must have populated the index and any descriptions first.
An absent index returns `ErrKind.File`/`ErrCode.Unavailable`; invalid objects or
arguments return `Invalid`, denied listing rights `Denied`, exceeded limits
`Limit`, and unreadable/corrupt indexes `IO`. On failure the page is invalid;
capture `Error.Last()` immediately. A successful read clears the operation error.
The existing `DOWNLOAD` command is unchanged; file selection and full transfer
acceptance remain separate from this read-only API.

### Reading Archives (4.00)

`Archive` is a format-neutral reader backed by **unarc-rs**. It supports the
formats and compression methods implemented by the installed backend, including
legacy BBS archives, ZIP, RAR, 7z, TAR, compressed TAR and single-file compression.
`Archive.Formats()` returns the supported format names as a dynamic `STRING[]`.
`Zip.Create()` remains the separate ZIP-writing API.

There are no `HasAccess()` or `CanDownload()` members and no implicit board
file-area checks. Opening uses ordinary PPL file-path resolution; archive
passwords are decoding credentials, not board access levels.

| Static call | Result |
| :--- | :--- |
| `Archive.Open(path [, options])` | `ARCHIVEREADER`; check `Valid` |
| `Archive.Options()` | Mutable `ARCHIVEOPTIONS` with defaults |
| `Archive.Formats()` | Supported format names as `STRING[]` |

Automatic detection checks content first and uses filename hints when needed.
The compound extensions `.tgz`/`.tar.gz`, `.tbz`/`.tbz2`/`.tar.bz2` and `.tar.Z`
select the corresponding TAR wrapper when compatible with the detected stream.
An explicit `options.Format` overrides detection.

Options are copied when opening. Changing an options object afterward does not
change an existing reader.

| Writable option | Default | Maximum |
| :--- | :--- | :--- |
| `Password` | Empty `PASSWORD` | Optional backend password |
| `Format` | Empty `STRING` (automatic) | Case-insensitive supported format name |
| `MaxEntryBytes` | 16 MiB (`LONG`) | 64 MiB |
| `MaxTotalBytes` | 64 MiB (`LONG`) | 256 MiB |
| `MaxEntries` | 10,000 (`INTEGER`) | 100,000 |

Numeric limits must be positive: zero or negative values report `ErrCode.Invalid`,
and values above the maximum report `ErrCode.Limit`. Invalid assignments leave the
previous value unchanged and update `Error.Last()`. Encrypted headers may require
a password even to enumerate entries. Unsupported encryption and wrong/missing
passwords are reported explicitly.

For case-sensitive passwords, assign a string literal or a `STRING` variable
directly to `options.Password`. The archive setter preserves its exact case.
An existing native `PASSWORD` variable retains PPL's board-password normalization,
which may already have lowercased the value before this API receives it.

The byte limits bound accepted decompressed data, not peak process memory or CPU
time. unarc-rs buffers entries, and some legacy decoders check actual output size
only after allocation. Compressed containers, solid-archive dictionaries, headers
and caches can require additional work or memory. Do not treat these limits as an
isolation boundary for hostile archives.

#### Forward-only reader

| Member | Result / behavior |
| :--- | :--- |
| `Valid` | Read-only `BOOLEAN`; open and usable |
| `Format` | Read-only format name |
| `Entry` | Read-only current `ARCHIVEENTRY` snapshot |
| `Next()` | `BOOLEAN`; skips unread current data and advances |
| `ReadBytes()` | Current regular file as `BYTES` |
| `ReadText()` | Current regular file as `STRING`, using runtime-400 file-text decoding |
| `Extract(destination [, overwrite])` | `BOOLEAN`; extract the current regular file to an explicit server-side path |
| `Rewind()` | `BOOLEAN`; reset the cursor without resetting the decompression budget |
| `Close()` | `BOOLEAN`; release resources, safe to repeat |

Before the first `Next()` and at the end, `Entry.Valid` is false. `Next()` returns
false at both end-of-archive and failure: `Error.Last().OK` distinguishes them.
End-of-archive does not close the reader. Each current entry can be read only
once, using any one of the three read/extract calls. A second read reports
`ErrCode.Invalid`; use `Rewind()` to read it again.

Metadata-only iteration skips unread data through the backend without applying
the byte read limits to each listed file. `MaxEntries` counts entry visits over
the reader's lifetime, including after rewinding. `MaxTotalBytes` counts decoded
file data across reads and rewinds; rewinding does not replenish either budget.
For solid ACE archives, reading after skipping earlier entries replays preceding
file data to rebuild the compression history. That decoded data also consumes
the byte budget, and a required predecessor can exceed the configured read limit.
Backend decompression or limit failures invalidate the reader; invalid cursor
operations such as reading an entry twice leave it usable.

`ReadBytes()` returns empty bytes for both an empty file and a failure, so check
`Error.Last()` immediately. `ReadText()` returns the text before the first NUL
or Ctrl-Z byte, so a SAUCE record or other trailing data in a `FILE_ID.DIZ` is
not part of the result; use `ReadBytes()` to get the complete member. The
returned text is decoded like runtime-400 file text: UTF-8 when it has a BOM or
is valid UTF-8, otherwise CP437. This differs from the strict UTF-8-only
`BYTES.ToString()`.
It does not execute BBS macros. Sanitize untrusted text and filenames for the
terminal renderer before displaying them.

Extraction never derives a disk path from the member's stored name. It writes a
temporary file and publishes only on success. `overwrite` defaults to false.
Symbolic-link destinations and special files are rejected; links in the archive
are never followed or created. The archive file and the extraction destination
must not themselves be symbolic links, but linked directories along either path
are followed like any other PPL file access. Extraction never overwrites the
archive being read, including through a linked directory or a hard link. A saved
metadata snapshot survives cursor movement and closing, but cannot itself be used
to read old entry data.

#### Entry metadata

All `ARCHIVEENTRY` properties are read-only:

| Property | Type | Meaning |
| :--- | :--- | :--- |
| `Valid` | `BOOLEAN` | Snapshot represents an entry |
| `Index` | `LONG` | Zero-based ordinal; duplicate names remain distinct |
| `Name` | `STRING` | Full stored archive path |
| `FileName` | `STRING` | Last path component |
| `Size`, `CompressedSize` | `LONG` | Sizes reported by archive metadata, not trusted allocation limits |
| `Method` | `STRING` | Backend compression-method description |
| `Kind` | `ArchiveEntryKind` | `File`, `Directory`, `SymbolicLink`, `HardLink`, `Special` or `Unknown` |
| `LinkTarget` | `STRING` | Stored target when exposed by the backend; never resolved |
| `HasLinkTarget` | `BOOLEAN` | Whether a target is available |
| `IsDirectory`, `IsLink` | `BOOLEAN` | Convenience checks derived from `Kind` |
| `IsEncrypted` | `BOOLEAN` | Backend entry encryption metadata |
| `Date`, `Time` | Native `DATE`, `TIME` | Archive date/time components, empty when unavailable; no assumed timezone |

Only regular files can be read or extracted. Directories report `Invalid`;
links, special and unknown entries report `Unsupported`. They are still listed
and are never silently represented as empty regular files. Some formats cannot
expose link targets through their headers, so `HasLinkTarget` can be false for a
known link.

```PPL
ARCHIVEREADER reader = Archive.Open("upload.lzh")
IF !reader.Valid THEN
    PRINTLN Error.Last().Message
    EXIT
ENDIF

WHILE reader.Next() DO
    ARCHIVEENTRY entry = reader.Entry
    IF entry.Kind = ArchiveEntryKind.File THEN
        IF UPPER(entry.FileName) = "FILE_ID.DIZ" THEN
            STRING description = reader.ReadText()
            IF Error.Last().OK THEN
                PRINTLN description
            ENDIF
            BREAK
        ENDIF
    ENDIF
ENDWHILE
ERROR result = Error.Last()
IF !result.OK PRINTLN result.Message
reader.Close()
```

Archive failures use `ErrKind.File`: `Unavailable` for missing input, `Io` for
I/O, `Format` for corrupt data, `Unsupported` for unsupported formats or methods,
`Denied` for password failures, `Limit` for processing limits and option values
above their maximum, and `Invalid` for other invalid options or cursor state.
Successful operations clear the last operation error. Capture it before cleanup
calls such as `Close()`.

This API does not append to archives, extract entire trees, resolve links, open
nested archives automatically, or assemble multi-volume archives.

### Marking Files (4.00)

`directory.Flag(fileName)` adds one file from that directory to the current
session's download batch. The directory object already identifies its conference
and file area; no file ID or extra conference/area arguments are needed.
The name is matched exactly, ignoring ASCII case. It is not interpreted as a
wildcard pattern or command line, even when it contains spaces. Paths, control
characters, empty names and names longer than 1,024 UTF-8 bytes are invalid.

```PPL
DIRECTORY directory = Session.Directory
BOOLEAN marked = directory.Flag("example.zip")
IF !marked THEN
	ERROR failure = Error.Last()
	PRINTLN "Not marked: ", failure.Code
ENDIF
```

`TRUE` means the file is marked, including an already marked file. It never adds
a duplicate or clears other marks. `FALSE` means no mark was added; inspect
`Error.Last()` immediately. Success clears the operation error. Current
conference/list/download rights are checked against the live configuration;
an obsolete directory snapshot cannot grant access. A new mark also checks the
batch limit and download credit, including costs reserved by existing marks,
without debiting the account. Missing, deleted, unindexed and symlinked files
cannot be marked. No index is created by the name lookup.

Failures use `ErrKind.File`: `Invalid` for an invalid name or stale directory,
`Denied` for missing rights/current user or insufficient credit, `Limit` for a
full batch, `Unavailable` for a missing index or unavailable file, and `IO` for
index/lookup/accounting errors. Ambiguous case variants in a damaged index fail
rather than selecting an arbitrary entry.

The method displays no prompts, consumes no caller tokens and does not start a
transfer or change conferences. Download stays a separate BBS step using the
existing marked batch and its usual checks and dialogs. Legacy `FLAG` and
`DOWNLOAD` keep their existing semantics. The [file browser PPE](../ppe/files/src/main.pps)
uses `M` to mark a file from either its list or detail view. `D` is a separate
action that releases terminal input and runs `COMMAND FALSE, "D"`: the normal
BBS download command with its command-level permission check and marked batch.
It does not automatically mark the highlighted file. Completion or cancellation
returns to the same browser view; an empty batch uses the normal filename prompt.
No new download API is involved.

The browser uses English labels and takes no arguments. If caller tokens
remain, it refuses `D` with a status message and leaves them untouched:
legacy `COMMAND` consumes the shared token queue, and `TOKENIZE` cannot restore
arbitrary tokens losslessly. Marking and browsing remain available in that case.

### Messages (4.00)

A message is read out of its area as a `MSG`. What `GETMSGHDR` returned as a
string picked by a number is a member with a type of its own:

```PPL
AREA area = Session.Area
MSG msg = area.Read(1)

IF msg.Valid THEN
	PRINTLN msg.Number, "  ", msg.From, " -> ", msg.To
	PRINTLN msg.Subject, "  ", msg.Date, " ", msg.Time
	PRINTLN msg.Text()
ENDIF
```

| Member | Type | Description |
| :--- | :--- | :--- |
| `Valid` | `BOOLEAN` | Whether the area has that message |
| `Number` | `LONG` | The number it was read under |
| `From`, `To`, `Subject` | `STRING` | Who wrote it, who it is for, what it is about |
| `Date`, `Time` | `DATE`, `TIME` | When it was written |
| `ReplyTo` | `LONG` | The message this one answers, zero when it answers none |
| `Status` | `STRING` | The one character `PCBoard` kept, as `HDR_STATUS` reports it |
| `IsPrivate`, `IsRead`, `IsDeleted`, `IsEcho`, `NeedsPassword` | `BOOLEAN` | What the header says about it |
| `Size` | `LONG` | How many bytes the body holds |
| `Text()` | `STRING` | The body |
| `MarkRead()` | `BOOLEAN` | Mark personal mail addressed to the current caller as read |

A message is addressed by its **number**, not by its position. A message base is
sparse: numbering starts at `LowMsg()` and a deleted message leaves its number
behind, so a walk counts over the range and asks each one whether it is there:

```PPL
LONG n

FOR n = area.LowMsg() TO area.HighMsg()
	MSG msg = area.Read(n)
	IF !msg.Valid CONTINUE
	PRINTLN msg.Number, " ", msg.From, " ", msg.Subject
NEXT
```

Message numbers and body sizes are `LONG`. JAM counts them in 32 unsigned bits,
which all fit in a signed 64-bit value, and ordinary integer literals can be
added or compared without narrowing. A number outside JAM's range is one no
message has, so `Read()` answers an invalid `MSG` rather than wrapping.

`LONG` and `ULONG` are signed and unsigned 64-bit integers in language 4.00.
Before 4.00, `LONG` was a synonym for the 32-bit `INTEGER`, and `ToLong()`
therefore performed the same conversion as `ToInteger()`. In 4.00 `ToLong()`
returns the new 64-bit type; `ToULong()` returns `ULONG`. When upgrading old
source, replace an old `ToLong(value)` with `ToInteger(value)` to keep its
32-bit behavior. The PPL language server's **Upgrade file to language version
400** action applies that rewrite automatically.

That is also why messages are not a collection: `[ ]` indexes a position
everywhere else in the language, and a message number is not one.

The body stays in the base until `Text()` asks for it, which is why it is a call.
A listing that only prints headers never pays for a single body.

A number outside the base, an empty slot or an entry JAM reports as deleted is
an ordinary lookup miss: `Read()` answers an invalid `MSG`, `Text()` answers an
empty string and `Error.Last().OK` remains true. Running off the end of `Find()`
works the same way.

#### Who may see a message is the program's decision

`Read()` and `Find()` return what the message base holds. They do **not** apply
the checks the interactive reader applies: returned headers can carry private,
password-protected or deleted flags; entries reported as missing behave as
described above. This is
deliberate. A PPE is installed by the SysOp and runs with the board's own reach,
and a maintenance or statistics program needs the unfiltered view.

The consequence is that **a program showing message content to a caller has to
filter it itself.** The header carries what that decision needs:

```PPL
LONG n
BOOLEAN mine

FOR n = area.LowMsg() TO area.HighMsg()
	MSG msg = area.Read(n)
	IF !msg.Valid || msg.IsDeleted CONTINUE
	IF msg.NeedsPassword && !Session.IsSysop CONTINUE
	mine = (msg.To = Session.UserName) || (msg.From = Session.UserName)
	mine = mine || (msg.To = Session.AliasName) || (msg.From = Session.AliasName)
	IF msg.IsPrivate && !mine && !Session.IsSysop CONTINUE
	PRINTLN msg.From, ": ", msg.Subject
NEXT
```

One thing the interactive reader honours cannot be reproduced this way: a header
marked as not for display carries no member of its own, so a PPE cannot see that
flag. A program that must match the reader exactly is not yet able to.

Reading changes nothing. `Read()`, `Find()` and `Text()` never set the read flag
and never move the caller's last-read pointer, so walking an area leaves the
board as it was and a second walk sees the same thing. `IsRead` reports the
stored flag, which the interactive reader or an explicit `MarkRead()` call sets.

#### Marking personal mail as read

A custom reader can call `msg.MarkRead()` after successfully displaying the
body. It uses the built-in reader's personal-mail handling: only messages
addressed to the current caller's real name or alias (case-insensitively) are
marked. It sets the received timestamp on the first read and generates any
requested return receipt, clearing the request so repeated calls do not
duplicate receipts.

```PPL
MSG msg = Session.Area.Read(number)
IF msg.Valid THEN
    STRING body = msg.Text()
    IF Error.Last().OK THEN
        PRINTLN body
        BOOLEAN marked = msg.MarkRead()
        IF !Error.Last().OK PRINTLN Error.Last().Message
    ENDIF
ENDIF
```

`TRUE` means eligible personal mail, including mail already marked read.
Public mail (`ALL`), `@` recipients, somebody else's mail, and messages removed
since the snapshot was obtained return `FALSE` without an error. An invalid
`MSG` reports `ErrKind.Msg` / `ErrCode.Invalid`; no current user reports
`ErrCode.Denied`. Filesystem and corrupt-base failures report `ErrCode.Io` and
`ErrCode.Format` and enter an `ON ERROR` handler.

The call is noninteractive and does not change conferences, consume tokens,
advance last-read pointers, or perform read accounting. It does not verify
that the body was displayed or apply content-access/password checks: those
remain the custom reader's responsibility. The `MSG` remains a snapshot;
call `area.Read(msg.Number)` again to see the updated `IsRead` and `Status`.

An operation that cannot read the base is different. `Read()`, `Find()`,
`LowMsg()`, `HighMsg()` and `Text()` keep their normal invalid/zero/empty return
value, and also report `ErrKind.Msg`: `ErrCode.Io` for a filesystem failure and
`ErrCode.Format` for corrupt JAM data. Those failures enter an `ON ERROR`
handler. An invalid `MsgField` reports `ErrCode.Invalid`.

An area is read through one open message base rather than opening it again for
every message, which is what makes the walk above worth writing. The base is
opened when a PPE first reads from that area and kept until it reads from
another one or the PPE ends. A message written after it was opened is still
found: writing through `MESSAGE`, `SETMSGHDR`, `KILLMSG` or `MOVEMSG` takes the
base again, and a number past the end is looked up once more before it is
reported missing. `LOMSGNUM()` and `HIMSGNUM()` open the base on every call, so
they remain the way to watch a base another node is writing to.

`Find` is `SCANMSGHDR` with a type instead of a field number. It matches without
regard to case, anywhere in the field, and answers an invalid `MSG` when nothing
matches. The `start` argument is what walks on to the next match:

```PPL
MSG hit = area.Find(MsgField.To, "STAN")

WHILE hit.Valid DO
	PRINTLN hit.Number, " ", hit.Subject
	hit = area.Find(MsgField.To, "STAN", hit.Number + 1)
ENDWHILE
```

`MsgField` is `To`, `From` or `Subject`. Its values are the matching `HDR_*`
constants, so naming one is a way of writing the number.

A `MSG` is a read-only snapshot of what the area holds. `GETMSGHDR`,
`SETMSGHDR`, `SCANMSGHDR` and the `MESSAGE` statement are unchanged.
For interactive entry, replies and editing, use the `Session` message methods
below. `msg.Header` returns a mutable `MSGHEADER` copy without changing storage.

> The type is called `MSG` rather than `MESSAGE` because `MESSAGE` has been a
> statement since PPL 1.00 and keeps that meaning.

### Collections

A collection property returns an ordinary array snapshot. It answers `Len()`,
is read with an index and can be walked with `FOREACH`:

```PPL
CONFERENCE conf = Session.Conference
DOOR item

FOREACH item IN conf.Doors
	IF item.HasAccess() PRINTLN item.Name
ENDFOREACH
```

The index is there when a single entry is wanted, and `Len()` when only the
number matters:

```PPL
PRINTLN conf.Areas.Len(), " areas, the first is ", conf.Areas[0].Name
```

An index no entry has answers with an invalid object rather than failing, so
`Valid` is what to ask. Collection properties return array snapshots; bind one
to a variable when it will be reused.

An array snapshot is an ordinary value, so it can be held in a variable. Naming
it once avoids rebuilding it and is the clearest form for repeated access:

```PPL
AREA list[] = Session.Conference.Areas
AREA item

FOREACH item IN list
	PRINTLN item.Name
ENDFOREACH
```

## Board and session (4.00)

`Board` and `Session` are the two other objects that stand for themselves, so
they need no parentheses either. They split what the board *is* from what this
one call *is doing*.

`Board` is a snapshot of the configuration, conferences and users. It is taken the
first time a PPE reads `Board` and stands for the rest of the run, so touching it
inside a loop is not paid for again. The one exception is the user list: after
the PPE creates or saves a user, the next `Board` read sees the current users.
A `BOARD` value kept in a variable keeps the list it was read with:

| Member | Type | Description |
| :--- | :--- | :--- |
| `Name` | `STRING` | Board name |
| `Location` | `STRING` | Where the board says it is |
| `Operator` | `STRING` | Operator named for `EMSI` |
| `SysopName` | `STRING` | The sysop's display name |
| `NodeCount` | `INTEGER` | Number of configured nodes |
| `Conferences` | `CONFERENCE[]` | The conferences of the board |
| `Users` | `USER[]` | The registered users of the board |
| `AddUser(name)` | `USER` | Creates a user and returns its writable record |
| `FindUser(name)` | `USER` | The writable record of the user with that name |

`Conferences` is what lets a PPE walk the board without `HIGHCONFNUM()`. An index
no conference has answers with an object whose `Valid` property is false.
Listing conferences says nothing about who may enter
one, so check `HasAccess()` before showing a name:

```PPL
CONFERENCE conf

FOREACH conf IN Board.Conferences
	IF conf.HasAccess() PRINTLN conf.Number, " ", conf.Name
ENDFOREACH
```

`Users` exposes every registered user as a read-only `USER` snapshot. The
collection is fixed when `Board` is first read, and an index it does not contain
returns an empty user whose `Valid` property is false:

```PPL
USER user

FOREACH user IN Board.Users
	PRINTLN user.Name, " from ", user.City
ENDFOREACH
```

The snapshot includes the user's notes and contacts, but assignments and
`SetPassword()` are refused. Use `Session.User` when changing the caller.
Board metadata reads do not materialize the full user array. `Users` and
`Conferences` build and cache their PPL arrays on first access from the state
captured for this `Board` snapshot. `Board.Users` is not a paginated or searchable
userbase API; retaining it can retain the captured user data for the PPE run.

`AddUser(name)` creates a user with the defaults `ADDUSER` uses and returns its
record. An empty name, or one another user already has as a name or alias,
fails with `ERR_INVALID` and returns an invalid `USER`; a failed save reports
`ERR_IO`. `FindUser(name)` looks a user up by name and returns an invalid
`USER` without an error when nobody has that name. For the caller it returns
`Session.User`.

A record is written through: each assignment or `SetPassword()` is saved at
once and merged with changes other nodes made to fields the PPE did not touch.
Records of the same user share one state, so every handle in a PPE sees the
same values. If the user is removed or replaced, for example by a sysop pack,
the record becomes invalid and a write fails with `ERR_IO` instead of
recreating the user:

```PPL
USER user

user = Board.AddUser("New Caller")
IF (user.Valid) THEN
	user.City = "Berlin"
	user.SecurityLevel = 20
ELSE
	PRINTLN Error.Last().Message
ENDIF
```

`Session` is the call in progress. Unlike `Board` it is read live, so a value
kept in a variable still answers with what the session became:

| Member | Type | Description |
| :--- | :--- | :--- |
| `Conference` | `CONFERENCE` | The conference the caller is in |
| `User` | `USER` | The caller's own record |
| `Area`, `Directory` | `AREA`, `DIRECTORY` | The message area and file directory in use |
| `UserName`, `AliasName` | `STRING` | Who is calling |
| `SecurityLevel` | `INTEGER` | The caller's current security level |
| `Node` | `INTEGER` | Node number, as `PCBNODE()` reports it |
| `MinutesLeft` | `INTEGER` | Minutes left in this call |
| `PageLength` | `INTEGER` | Lines before a `MORE` prompt |
| `Language` | `STRING` | Selected language |
| `IsLocal`, `IsSysop` | `BOOLEAN` | How the caller got on |
| `RequestPasswordRecovery(userName)` | `BOOLEAN` | Request recovery mail for a login name or alias |
| `PostMessage(area [, header [, initialText [, skipHeaderPrompts]]])` | `MSG` | Compose and save a new message in the given area |
| `ReplyMessage(original [, header [, initialText]])` | `MSG` | Compose and save a reply in the original message's area |
| `EditMessage(original [, header])` | `MSG` | Edit and replace the same stored message |
| `ReplyHeader(original)` | `MSGHEADER` | Obtain the normal reply defaults without opening the editor |

```PPL
PRINTLN "Node ", Session.Node, ", ", Session.MinutesLeft, " minutes left"
PRINTLN "In ", Session.Conference.Name, " on ", Board.Name
```

Where a conference, area or directory sits is asked of the thing itself:
`Session.Conference.Number`, `Session.Area.Number`, `Session.Directory.Number`.

### Requesting password recovery

`Session.RequestPasswordRecovery(userName)` (language/runtime 400) requests a
temporary password using the existing recovery service and only the target
account's saved email address. Names and aliases match case-insensitively, with
surrounding whitespace ignored. It can be called from login, direct-PPE or
ordinary sessions, including sysop tools acting for another user. The PPE
controls access and dialogue; the function does not check caller permissions,
print anything, disconnect, switch users or authenticate anyone.

`FALSE` means recovery is globally disabled. Otherwise `TRUE` means the request
was accepted, **not** that mail was sent. Unknown/empty names, excluded accounts,
rate limits, persistence and SMTP failures have the same public result and do
not publish details through `Error.Last()` or enter `ON ERROR`; a completed call
clears an earlier error. Details are logged for the sysop. Existing target-account
exclusions and account/board limits still apply, with no extra per-connection cap.
Temporary-password verification and the mandatory password change remain in the
native login. A successful normal-password login cancels that account's pending
recovery, so a login PPE should end the connection after its confirmation when
requesting recovery for the caller.

### Composing and editing messages

These language/runtime 400 methods run the board's interactive message workflow,
including access checks, editor selection and persistence. The PPE does not
create temporary editor files. `PostMessage` uses its explicit area;
`ReplyMessage` and `EditMessage` use the original `MSG`'s area. Caller tokens and
the current conference/area are restored after the call, without granting the
target conference's security bonus.

`MSGHEADER` is a local value with four writable fields:

| Field | Type | Default |
| :--- | :--- | :--- |
| `From` | `STRING` | Empty; uses the caller's normal session identity when passed |
| `To` | `STRING` | Empty; new-message entry defaults to `ALL` |
| `Subject` | `STRING` | Empty |
| `IsPrivate` | `BOOLEAN` | `FALSE` |

Header arguments are complete defaults, not patches, and are passed by value.
Use `original.Header` for edits and `Session.ReplyHeader(original)` for replies.
Changing a header never writes immediately; final values come from the returned
`MSG`. Sender changes require the board's header-edit permission. Area privacy,
recipient validation and other security rules still apply. Changing the privacy
of an existing message additionally requires the native protect/unprotect
permission; unchanged private metadata is preserved.

With a header argument, the board offers its recipient and subject defaults in
the dialogue before opening the body editor. Sender editing is offered only to
callers with header-edit permission. For existing messages, the privacy prompt
requires protect/unprotect permission and the header dialogue requires message
entry permission. `EditMessage(original)` without a header opens only the normal
text editor. Header changes remain part of the draft until it is saved.

If the PPE has already collected the header, use
`Session.PostMessage(area, header, initialText, TRUE)` to open the editor
without asking any header questions. Supply one explicit recipient (`@LIST@`
is interactive only). The board checks the header against the target area's
rules; an invalid recipient or conflicting privacy setting fails rather than
falling back to `ALL` or public mail. No return receipt is requested. The
caller can still edit the body, save, or abort. Omitting the flag or passing
`FALSE` keeps the usual prompts.

```PPL
AREA area = Session.Area
MSG posted = Session.PostMessage(area)
MSG original = area.Read(42)
MSG reply = Session.ReplyMessage(original)
MSG edited = Session.EditMessage(original)
```

```PPL
MSGHEADER header
header.To = "ALL"
header.Subject = "Status report"
MSG report = Session.PostMessage(Session.Area, header, preparedText)

MSGHEADER replyHeader = Session.ReplyHeader(original)
replyHeader.Subject = "Another topic"
MSG response = Session.ReplyMessage(original, replyHeader, preparedText)
```

`initialText` is an editable body, not a protected prefix. The internal editor
starts the cursor at its end, preserving trailing CRLF, LF or CR line breaks.
One trailing line break starts the cursor directly below the last text line;
two leave a blank line before the cursor. External editors control their own
cursor positioning. Replies retain the
original as an authorized quote source and derive numeric/network reply links
from it. Reply defaults account for private/netmail messages and replies to the
caller's own message. `ReplyHeader` performs read/password checks but opens no
editor and saves nothing.

Editing preserves the message number and unexposed JAM metadata, including
attachments. Stale originals are rejected; edits compare the stored header and
body again inside the replacement transaction, so concurrent changes are not
overwritten. Read a fresh `MSG` before starting another operation on a message
whose header has changed.

Successful calls return a valid saved `MSG`. Ordinary abort or disconnect before
saving returns an invalid `MSG`. Operational errors set `Error.Last()` with
`ErrKind.Msg` and support `ON ERROR`; save the `ERROR` value before another I/O
operation replaces it. `ReplyHeader` returns an empty header on failure, so
check `Error.Last()` before using it.

The return snapshot is captured at the write, without a fallible post-save
reload. If accounting, output, reply bookkeeping or a later carbon copy fails
after the first message was saved, the result still identifies that saved
message and `Error.Last()` reports the failure. Do not retry blindly. For carbon
lists the result identifies the first saved recipient copy. `ON ERROR` dispatches
after the invoking VM instruction completes, as described above; a handler must
not assume that an error means nothing was saved.

#### External editor protocol

Icy Board creates an isolated exchange directory and owns these RA-style files:

| File | Contents |
| :--- | :--- |
| `MSGINF` | Six lines: from, to, subject, constant `1`, area name, private `YES`/`NO` |
| `MSGTMP` | Initial text or already prepared quotes; replaced by the saved body |
| `RESULT.ED` | Optional output: anonymous flag (ignored), changed subject, editor identity/version |

Missing `RESULT.ED` or an empty subject preserves the original subject. The
editor cannot change the sender, recipient, private flag, or other JAM header
fields through these files. Board composition retains existing thread and
attachment metadata and records the editor identity as a JAM PID subfield.
The board enforces its message line limit and existing escape-code policy.

Native/DOS editors use CP437 files and CRLF. Byte 141 in a non-BOM body is
treated as a legacy soft return. PPE editors receive UTF-8 with a BOM; the
importer also recognizes the BOM written by `FPUTLN`. Successful
editor output is imported into the draft before the board saves it. Aborts and
invalid output do not replace the stored message. RA has no separate quote-source
file: an empty reply body is prefilled with prepared quotes; with `initialText`,
the external editor receives that body. The internal editor retains the separate
quote source for insertion.

#### Configuring the editor

In `icbsetup`, open **Configuration Options > External message editor**.
The default is `Internal`, preserving the existing line/full-screen editor
selection. An external editor replaces the full-screen choice for board
composition, including the `Session` message methods.

| Setting | Meaning |
| :--- | :--- |
| Mode | `Internal`, `Program`, `Script`, `Dos`, or `Ppe` |
| Path | Executable/script/PPE path, or the DOS installation directory; relative to the board root |
| Arguments | Native/PPE arguments, or one DOS command line including its executable/batch filename |
| Dropfile | Existing board dropfile format for native/DOS editors; PPE editors need none |
| Timeout | Maximum runtime in seconds, also bounded by the caller's remaining session time |
| DOS memory | Emulated RAM in MiB |

Native `Program` runs directly; `Script` runs with `sh`. Arguments use shell-style
quoting but are not evaluated as shell commands. Both communicate through
CP437 stdin/stdout pipes, not a PTY. The board translates UTF-8 callers at this
boundary. `{work}`, `{node}`, `{baud}`, and `{time}` expand in native/DOS
arguments; node is the board's zero-based node index and time is remaining whole
minutes rounded up. The native process also receives `ICB_EDITOR_DIR`.

PPE editors receive the isolated exchange directory as their first `GETTOKEN`,
followed by the configured arguments. Use `EXIT` for normal completion and
`STOP` to cancel. Only a saved body is imported; execution errors do not send
anything. Native/DOS status `0` means saved, `1` aborted/empty, `2` time or
inactivity expiry (disconnect), and other statuses mean failure.

The bundled `ppe/ledit` package is a standalone full-screen PPE editor for this
contract. It has no dependency on LiQUiD Read and no longer posts messages with
`MESSAGE` itself. Build it with `pplc ppe/ledit/ppl.toml` (runtime 400 is set in
the manifest), install `ppe/ledit/target/icboard/ledit.ppe` in the board, and use:

```toml
[message.external_editor]
mode = "Ppe"
path = "ppe/ledit.ppe"
arguments = ""
drop_file = "None"
timeout_seconds = 900
```

The editor uses English labels. The user's full-screen editor preference must be
enabled. `ledit` receives the header and draft from the board, including prepared
reply quotes. Ctrl+S saves; Ctrl+A or Escape aborts. Arrow keys, Home/End,
Page Up/Down, Enter, Backspace and Delete edit the body. The board owns header
editing, recipient validation, permissions, threading and persistence.

The editor uses an 80x25 layout, with up to 200 lines and 76 characters per
line; it rejects larger incoming drafts without replacing them. The board's
own line limit still applies. Exchange files are UTF-8. Byte-oriented keyboard
events are decoded according to `Terminal.Info.Utf8`; the editor uses a private
binary scratch file in the exchange directory for UTF-8 input. Incoming text is
displayed without executing its control characters or `@` macros. Empty saves
are treated as aborts. The `message_api_ledit_standalone_editor_contract` test
compiles the editor source and exercises Post/Edit/Reply independently of any
reader, checking persisted JAM data and rendered 80x25 output.

DOS requires the assets installed by `icbsetup dos-image`. Each invocation uses
a temporary copy of the installation and fresh exchange files in `C:\DOOR`.
Only the message result is read back: editor preferences and other installation
changes are not persisted. DOS execution is serialized with other native DOS
doors. `DorInfo` supplies `DORINFO1.DEF` as well as the node-specific filename;
`ExitInfoBBS` also supplies DORINFO for editors needing both.

For an ICE Edit installation containing `X00.EXE`, a configured startup batch
can contain:

```bat
@ECHO OFF
X00.EXE E
ICEEDIT.EXE /D:C:\DOOR /N:1
```

Set ICE Edit's **Errorlevels** option to **Yes**. With X00 1.24, ICE Edit 2.35
requires the locally tested native-x86 UART fix that acknowledges THRE
interrupts. The pinned dependency does not yet include that fix. Using the
local override, DORINFO alone passes rendered 80x25 metadata, visible input,
save and confirmed user-abort checks. However, opening ICE's quote window in
the complete LiQUiD Read reply test produces excessive space output and
times out. Complete ICE compatibility is therefore not established.
The EXITINFO binary layout has not been independently verified.

GEdit 2.10 has a verified direct-COM configuration that needs no X00 and works
with the pinned emulator dependency:

```bat
@ECHO OFF
SET GEDIT=BBS:DORINFO
GEDIT.EXE 1 57600 30 15 -N1 -A1 -R25
```

Use DOS mode, this startup batch as the command, and `DorInfo` as the dropfile.
The arguments above are the tested one-node, 25-row configuration. Both ICE
and GEdit treat incoming MSGTMP as a quote source, not an automatically loaded
draft. In GEdit, Ctrl-Q opens the quote window, Enter copies a line, and Ctrl-K
closes it. Ctrl-Z saves; the tested installation then asks about spell checking,
answered with N and Enter. Ctrl-O, A, Y, Enter confirms an abort. The real
LiQUiD Read PPE passed reply/save/abort checks including rendered input, quoted
original text, JAM persistence, privacy, threading and return to the list.
This does not establish arbitrary existing-message editing parity. GEdit's
DORINFO start screen does not display all MSGINF header fields.

### The session and the user are not the same thing

`Session.SecurityLevel`, `Session.PageLength`, `Session.Language`,
`Session.UserName` and `Session.AliasName` look like they repeat what
`Session.User` holds, and mostly they agree — but they are the call's values,
not the record's. `PCBoard` splits them that way and the split is kept:

- `Session.SecurityLevel` is what the caller may do **right now**, which a
  conference can raise for the duration. `Session.User.SecurityLevel` is what
  the user record says.
- `Session.PageLength` and `Session.Language` are what this call is using, and
  may have been changed for it alone. The `Session.User` ones are what the caller
  will get on the next call.

Read the session when asking what is in force, and the user when asking what is
stored. Writing goes to `Session.User`; the session's own values are read-only.

The session is read-only. The classic `CURCONF()`, `PCBNODE()`, `MINLEFT()` and the
`U_*` variables keep working unchanged.

## The caller (4.00)

`Session.User` is the caller's own record, read live and written through. It
gathers what the `U_*` variables report, so a 4.00 PPE does not have to remember
which predefined name holds which detail, nor bracket its work in
`GETUSER`/`PUTUSER`:

```PPL
PRINTLN Session.User.Name, " from ", Session.User.City
PRINTLN Session.User.SecurityLevel, " until ", Session.User.ExpirationDate

Session.User.City = "Berlin"
```

| Group | Members | Writable |
| :--- | :--- | :--- |
| Identity | `Valid`, `RecordNumber`, `Name`, `Alias`, `VerifyAnswer` | all but `Valid`, `RecordNumber` and `Name` |
| Address | `Street1`, `Street2`, `City`, `State`, `Zip`, `Country` | yes |
| Reaching them | `BusinessPhone`, `HomePhone`, `Email`, `Web`, `Gender`, `BirthDate` | yes |
| Sysop text | `Comment`, `SysopComment`, `Notes`, `SetNote(index, text)` | comments directly; notes through `SetNote` |
| Preferences | `ExpertMode`, `EditorMode`, `ClearScreen`, `ScrollMessageBody`, `ShortDescriptions`, `LongHeader`, `WideEditor`, `PageLength`, `Protocol` | yes |
| Preferences the session owns | `UseGraphics`, `UseAlias`, `Language`, `DateFormat` | no |
| Security | `SecurityLevel`, `ExpiredSecurityLevel`, `ExpirationDate`, `PasswordExpires`, `SetPassword(text)` | yes |
| Statistics | `TimesOn`, `FirstDateOn`, `LastDateOn`, `LastDirRead`, `MessagesRead`, `MessagesLeft`, `Uploads`, `Downloads`, `UploadBytes`, `DownloadBytes`, `DownloadBytesToday`, `MinutesToday` | no |
| Contacts | `Contacts`, `AddContact(service, account)`, `RemoveContact(index)` | through the methods; array property is read-only |

Whatever `PUTUSER` could write is writable here and is saved to the user file
immediately, so the object replaces the old round trip rather than sitting beside
it. The caller's `Name` identifies them and the board's own accounting is the
board's to keep, so both stay read-only; writing one is a compile error.
`RecordNumber` is the 1-based position of the record in the user file. Nobody
logged in reads as an empty user with `Valid` false rather than failing, so a
member is always safe to read.

Mutations are committed only when the user file is saved successfully. A save
failure restores both the live caller and the board's in-memory user record,
reports `ErrKind.User` / `ErrCode.Io`, and returns `FALSE` from mutating
methods. Property assignments publish the same error without changing their
old value. Invalid arguments report `ErrCode.Invalid`; a missing current user
reports `ErrCode.Unavailable`. Successful mutations clear an older error, but
never hide an error already raised within the same statement. Failures enter
an installed `ON ERROR` handler.

The cumulative statistics `TimesOn`, `MessagesRead`, `MessagesLeft`, `Uploads`
and `Downloads`, together with the byte totals `UploadBytes`, `DownloadBytes`
and `DownloadBytesToday`, are 64-bit `ULONG`, so they preserve the full counters
stored by the board. `PageLength`
accepts 0 through 65535; `SecurityLevel` and `ExpiredSecurityLevel` accept 0
through 255. An out-of-range write leaves the old value intact and reports
`ErrKind.User` with `ErrCode.Invalid`.

`EditorMode` is one `EDITORMODE` value — `Yes`, `No` or `Ask` — rather than the
two overlapping flags `PCBoard` kept. `SetNote(index, text)` writes one of the
five note slots, for an index from 0 to 4. `SetPassword()` hashes
the text the way the board is configured to; an empty password is refused with
`FALSE` and `ErrCode.Invalid`.

### Notes and contacts

`User.Notes` returns a five-element `STRING[]` snapshot. It is read with an
index, queried with `Len()` and walked with `FOREACH`. Mutation is explicit:

```PPL
Session.User.SetNote(0, "Called about the upload")
```

An index outside 0 through 4 is refused and leaves the notes unchanged. Passing
an empty string clears a slot. An array already returned by `User.Notes` remains
unchanged after `SetNote`; read the property again to obtain the new snapshot.
`Board.Users` entries are read-only and reject `SetNote`.

A contact is a built-in `CONTACT` record with two `STRING` fields, `Service` and
`Account`. `User.Contacts` returns a `CONTACT[]` snapshot in stable list order.
Service names are open strings, so a PPE can store a new service without a
language or user-schema change.

```PPL
CONTACT entry

FOREACH entry IN Session.User.Contacts
	PRINTLN entry.Service, ": ", entry.Account
ENDFOREACH

Session.User.AddContact("matrix", "@sysop:example.org")
Session.User.RemoveContact(0)
```

`AddContact()` trims and normalizes the service name, trims the account and
appends the contact. Duplicate services are allowed. A blank service or account
is refused with `FALSE` and `ErrCode.Invalid`. A user may hold at most 100 contacts; a further
`AddContact()` is refused with `ErrCode.Limit`. `RemoveContact(index)` removes
the entry at the zero-based index and answers whether it succeeded; an invalid
index returns `FALSE` and `ErrCode.Invalid`. Reading an out-of-range index from
the `Contacts` snapshot instead answers with an empty `CONTACT`.

The returned array is a snapshot. Adding or removing contacts does not mutate an
array already held by the PPE; read `User.Contacts` again to get the new list.

Mutations write straight through to the caller, so no `GETUSER`/`PUTUSER` round trip
is needed. `U_EMAIL` and `U_WEB` remain available for PCBoard 3.40 compatibility;
the object exposes these details as `User.Email` and `User.Web`, separately from
the contacts list.

## The `BYTES` type (4.00)

`BYTES` is a compact, growable binary blob — a contiguous run of bytes stored one
byte per byte, unlike `BYTE[]` which boxes every element. It is the type for
binary data, hashing, encoding and fast I/O. A `BYTES` value prints as
uppercase, separator-free hexadecimal, and `LEN(value)` returns its byte count.

`TOBYTES(value)` returns the binary representation of a supported scalar. Strings
use UTF-8; numeric values use their fixed-width little-endian representation.
Arrays, records, objects, tables, passwords and routine references are rejected
with `ErrCode.Invalid`. `value.ToString()` decodes UTF-8 and drops a leading BOM;
invalid bytes report `ErrCode.Format`.

```PPL
BYTES raw = TOBYTES("Grüße")
PRINTLN raw              ' 47 72 c3 bc c3 9f 65 -> "4772C3BCC39F65"
PRINTLN LEN(raw)         ' 7
PRINTLN raw.ToString()   ' Grüße
```

Binary file channels read and write `BYTES` without text conversion. `FREAD`
requires exactly the requested number of bytes; a short read stores an empty
blob and sets `FERR(channel)`. `FWRITE` writes the complete blob and pads it
with zero bytes when `size` is larger. `FDREAD` and `FDWRITE` provide the same
operations through the channels selected by `FDEFIN` and `FDEFOUT`.

```PPL
BYTES source = Bytes.FromBase64("AEEAf/8=")
FCREATE 1, "binary.dat", O_WR, S_DN
FWRITE 1, source, source.Len()
FCLOSE 1

BYTES target
FOPEN 1, "binary.dat", O_RD, S_DN
FREAD 1, target, 5
FCLOSE 1
PRINTLN target.ToHex()   ' 0041007FFF
```

## Encoding and digest functions (4.00)

`BASE64ENC(value)` encodes a `BYTES` blob as base64 text. A string argument is
taken as its UTF-8 bytes. `BASE64DEC(value)` decodes base64 text to a `BYTES`
blob; whitespace (for line-wrapped input) is ignored, and any other malformed
input reports `ErrCode.Format` through `Error.Last()`.

`value.GetChecksum(algorithm)` returns the checksum as raw `BYTES`. Supported
algorithms are `Checksum.CRC32`, `Checksum.MD5` and `Checksum.SHA256`; more can
be added without changing the method. MD5 and SHA-256 are intended for content
integrity and identity, not password storage. `value.ToHex()` returns an
uppercase hexadecimal `STRING` with two digits per byte, preserving leading
zero bytes. `value.ToString()` remains the UTF-8 decoder.

```PPL
PRINTLN BASE64ENC("Grüße")
BYTES decoded = Bytes.FromBase64("R3LDvMOfZQ==")
PRINTLN decoded.ToString()
STRING fingerprint = TOBYTES("abc").GetChecksum(Checksum.SHA256).ToHex()
PRINTLN fingerprint
```


## Math functions (4.00)

`SIN(radians)`, `COS(radians)` and `TAN(radians)` return the sine, cosine and
tangent of an angle given in radians. `ATAN(value)` returns the arctangent of
`value`, in radians. `LOG(value)` returns the natural logarithm of `value`.
`SQRT(value)` returns the square root of `value`. All six take and return
`DOUBLE`.

```PPL
DOUBLE pi
pi = 3.14159265358979
PRINTLN Sin(pi / 2.0)
PRINTLN Sqrt(2.0)
```

## HTTP objects (4.00)

PPL programs may use public HTTP and HTTPS destinations without board-specific setup.
Private, loopback, link-local and other special-use addresses remain blocked.
The sysop can optionally disable outbound access or restrict it to an exact
origin allowlist. New code receives a typed response instead of treating an HTTP
status or a transport failure as an empty string:

```PPL
HttpResponse response = Http.Get("https://api.example.com/status")
IF !response.Valid THEN
	PRINTLN Error.Last().Message
	EXIT
ENDIF
PRINTLN response.Status, " ", response.OK
PRINTLN response.Header("Content-Type")
PRINTLN response.Text()
```

`Valid` means the transport completed and the body stayed within its limit.
`OK` means status 200 through 299. A 404 is therefore valid but not OK. Other
properties are `Status`, `FinalUrl`, `Size` and `ContentType`. `Save(path)`
writes a body already held by a response. `Http.Download(url, path)` streams a
successful response through a temporary file and replaces the destination only
after the complete body arrives. Its successful response reports status and
size but does not retain another copy of the body; calling `Text()`, `Bytes()`
or `Save()` on that response reports `ErrCode.Invalid`.

`Text()` decodes the body strictly as UTF-8 and returns a `STRING`. A body in any
other character encoding reports `ErrKind.Net` with `ErrCode.Format`. `Bytes()`
returns the same body as `BYTES` without interpreting it, which is what an
image, an archive or any other binary answer needs:

```PPL
HttpResponse response = Http.Get("https://example.com/logo.png")
BYTES image = response.Bytes()
PRINTLN image.Len(), " bytes, SHA-256 ", image.GetChecksum(Checksum.SHA256).ToHex()
```

Use `Download()` to stream directly to a file without retaining the body in a
response; `Save()` writes a body the response already holds in memory.
Both `Text()` and `Bytes()` report `ErrCode.Invalid`
when the response never retained a body.

For a POST request or custom headers, build a request:

```PPL
HttpRequest request = Http.New(HttpMethod.Post, "https://api.example.com/items")
IF !request.SetHeader("Accept", "application/json") PRINTLN Error.Last().Message
IF !request.SetText(json, "application/json") PRINTLN Error.Last().Message
HttpResponse response = request.Send()
```

`SetQuery()`, `SetHeader()`, `SetText()`, `SetBytes()` and `SetForm()` change
the request and return `TRUE` on success.
On failure they return `FALSE`, leave the request unchanged, and publish details
through `Error.Last()`. `HttpMethod` contains `Get`, `Head`, `Post`, `Put`,
`Delete` and `Patch`.
`SetText()` needs a method that carries a body; on a `Get` or `Head` request it
reports `ErrKind.Net` with `ErrCode.Invalid`. Routing and hop-by-hop headers,
including `Host`, `Content-Length`, `Connection` and `Transfer-Encoding`, cannot
be set by a PPE.

`SetQuery(name, value)` replaces every query parameter with that decoded name,
preserves unrelated parameters and the URL fragment, and encodes the new name
and value automatically with RFC 3986 rules. `SetText()` sends its argument
verbatim, which is what JSON, XML and plain text need; do not URL- or
form-encode those bodies. `SetBytes(data [, contentType])` sends a `BYTES` value
without text conversion and defaults its content type to
`application/octet-stream`. Both body setters replace any existing body and
content type, and both reject `Get` and `Head` requests.

An `application/x-www-form-urlencoded` body is different: every value has
to be percent-encoded so that a `&` or `=` inside it cannot be mistaken for a
separator. `SetForm()` does that for one field and appends it to the body:

```PPL
HttpRequest request = Http.New(HttpMethod.Post, "https://api.pushover.net/1/messages.json")
request.SetForm("token", token)
request.SetForm("user", user)
request.SetForm("message", "SYSOP wants to chat")
HttpResponse response = request.Send()
```

Each call appends one `name=value` pair, encodes both sides, and sets
`Content-Type: application/x-www-form-urlencoded`. Repeated names are kept, as
an HTML form would send them. `SetForm()` refuses a `Get` or `Head` request, and
refuses to append to a body that `SetText()` wrote with a different content
type, so a form body and a JSON body can never be mixed by accident.

`Http.UrlEncode(text)` and `Http.UrlDecode(text)` handle one URL component with
RFC 3986 rules, where a space is `%20` and a `+` is literal.
`Http.FormEncode(text)` and `Http.FormDecode(text)` handle one
`application/x-www-form-urlencoded` field, where a space is `+`. `SetForm()`
already applies the form encoding automatically. Encode single values only,
never a whole `name=value&...` string, because the separators must stay
unencoded. Text is encoded as UTF-8 one byte at a time, so `ä` becomes
`%C3%A4`. Both decode functions replace byte sequences that are not valid UTF-8
rather than reporting them.

No `[ppl_http]` section is required. The default policy is equivalent to:

```toml
[ppl_http]
destination_policy = "public"
allow_http = true
```

Boards that want to restrict doors to specific services can use an exact origin
allowlist and adjust the resource limits:

```toml
[ppl_http]
destination_policy = "allowlist"
allowed_origins = ["https://api.example.com"]
max_response_bytes = 16777216
max_request_bytes = 1048576
connect_timeout_seconds = 5
request_timeout_seconds = 30
max_redirects = 3
max_concurrent_requests = 16
max_concurrent_per_node = 2
max_headers = 64
max_header_bytes = 65536
allow_http = false
```

The same optional controls are available under **Configuration Options → PPL
HTTP** in `icbsetup`; editing TOML directly is not required.

`public` permits HTTP and HTTPS destinations that resolve exclusively to public addresses.
Every redirect is checked and DNS answers are pinned to the connection. The
transport ignores system proxies. An allowlisted origin may deliberately name a
private service; scripts cannot add origins or relax any board limit.

Policy, DNS, TLS, timeout, size and file failures set `Error.Last()` with
`ErrKind.Net`. HTTP status codes remain on `HttpResponse.Status`.

## `Len()`  Function (4.00)

### Function
This overload returns the number of elements in one array dimension. PPL array
declarations still use upper bounds, so `INTEGER values(10)` contains eleven
elements and `Len(values, 0)` returns `11`. For multidimensional arrays, `dim`
is zero-based.

### Syntax
`Len(array, dim)`

`array`    An array expresison to get the length of

`dim`      The dimension to get the length of

## `FOREACH ... ENDFOREACH` Statement (4.00)

### Function

Walks every element of an array, whatever its rank. `FOR` needs one loop per
dimension and needs to know how many there are; `FOREACH` needs neither.

```PPL
STRING names(10)
STRING name

FOREACH name IN names
    PRINTLN name
ENDFOREACH
```

A two- or three-dimensional array walks exactly the same way, row-major, with the
last index moving fastest:

```PPL
INTEGER grid(9, 9)
INTEGER cell
INTEGER total = 0

FOREACH cell IN grid
    total = total + cell
ENDFOREACH
```

### Syntax

`FOREACH variable IN array`, the body, then `ENDFOREACH` or `NEXT`.

The loop variable is declared like any other and has to be able to hold an
element. It is a **copy**: assigning to it inside the loop changes the copy, not
the array. Write through the array itself when a walk should change it.
The source must be an array, not a scalar treated as a singleton. The target
must be a writable scalar, not an array, constant or routine. Ordinary scalar
assignment conversions apply; enum and record element types must match nominally.
The VM also checks these invariants before writing each element.

`BREAK` and `CONTINUE` work the way they do in every other loop. PPL arrays are
declared with upper bounds and index from zero, so `STRING names(10)` walks
eleven elements.

The collection expression is evaluated once and its array value is snapshotted
when the loop starts. Resizing or modifying the original array inside the loop
changes neither the visited values nor the number of steps.

`IN` is not a reserved word. Like `TO` and `STEP` it is only read as part of the
statement, so it stays available as a variable name.

`FOREACH` is the only flat walk there is. Indexing is bound to the rank: `a[i]`
reads a vector, a matrix wants `a[i, j]` and one index into it is a compile
error. Runtime 4.00 therefore stores `FOREACH`, its next step and its break as
dedicated bytecodes. The VM keeps the flat row-major iterator state; there are
no hidden element-count or element-access functions a PPE can call.

## Array members (4.00)

### Function

PPL 4.00 uses square brackets for array declarations and indexing. Empty
brackets declare a dynamic vector; commas declare a dynamic matrix or cube:

```PPL
INTEGER values[]
STRING matrix[,]
REGEXMATCH cubes[,,]
INTEGER fixed[10]
```

Functions can return dynamic arrays by adding the rank after the return type:

```PPL
DECLARE FUNCTION ReadValues() INTEGER[]

INTEGER values[]
values = ReadValues()
PRINTLN values[0]
```

Whole-array assignment copies the value and adopts its bounds when element type
and rank match, including ordinary variables declared with an initial upper
bound. Record array fields declared with bounds remain fixed in shape; dynamic
record fields (`[]`, `[,]`, `[,,]`) may adopt new bounds. Explicit dynamic declarations
such as `INTEGER values[] = { 1, 2 }` stay dynamic; `{}` initializes an empty
array. Local dynamic arrays start empty on each routine call and retain separate
storage across recursive calls. An array function that exits without assigning
its result returns an empty array, not the result of a previous call.

Array-returning functions and callbacks can be indexed directly at every rank:
`MakeVector()[i]`, `MakeMatrix()[i, j]`, `MakeCube()[i, j, k]`. The result and
indices are evaluated once, left to right. Modern record and array function
results belong to each invocation: a recursive call does not overwrite the
outer call's assigned result. Historical scalar function-result behavior is
unchanged.

Record array fields check the source's actual current shape, not just its
declaration. Assigning a resized incompatible array, including inside a record
literal or nested field, raises a runtime error before replacing the destination.

Routine parameters can also declare an array rank. In language 4.00 this
requires runtime 4.00; the argument must be an array with a compatible element
type and the same rank, not a scalar or one array element.

```PPL
PROCEDURE Inspect(INTEGER values[])
	PRINTLN values.Len()
ENDPROC

PROCEDURE ReplaceValues(VAR INTEGER values[])
	INTEGER replacement[] = { 7, 8 }
	values = replacement
ENDPROC
```

Value parameters receive independent array values (copy-on-write), including
the argument's current bounds. Array-returning calls, record array fields and
read-only array properties can be passed by value. Changing or redimensioning
the parameter does not change the caller's array. Parameters declared with
initial bounds, such as `INTEGER values[10]`, also adopt the argument's bounds;
they are not fixed-shape record fields.

`VAR` array parameters take writable array variables and copy their final value
and bounds back on return. As with existing `VAR` parameters, this is
copy-in/copy-out, not shared-reference aliasing: arguments are evaluated
left-to-right, and aliased parameters are written back in reverse parameter
order. The first parameter therefore wins when the same array variable is
passed more than once. Array-valued calls, read-only properties and record
temporaries are not writable variable arguments for `VAR`. Writable record
field paths are supported: dynamic fields can receive new bounds, whereas
fixed fields must still satisfy their declared shape at copy-out.

`VAR` targets are bound at their argument's position in the left-to-right
evaluation order. Indices are evaluated once, not again on return. Changing an
index variable in a later argument or inside the procedure does not redirect
copy-out. Record paths keep their selected indices and write into the caller's
current value, so unrelated fields are not replaced by a stale record snapshot.
Copy-out still validates the destination; binding a path does not permit
changing a fixed field's shape or writing through a read-only property.

Language 400 warns when two `VAR` arguments provably overlap, including the
same variable, equal constant indices, or a whole record/array and one of its
parts. This is a warning, not a ban. Dynamic indices are not assumed equal;
absence of a warning is not proof that targets are disjoint. Ordinary value
parameters do not participate. The editor diagnostic is `ppl.var-alias`.

Classic PPE runtimes below 400 copy out before restoring the routine's saved
frame, as original PCBoard does. In recursive calls, restoration can therefore
overwrite an inner `VAR` result targeting that routine's own parameter storage.
Runtime 400 retains its existing frame-safe rule: restore the caller's frame
first, then copy out the saved results. This runtime distinction also applies
to legacy-language source targeting runtime 400. Both use reverse parameter
order and once-bound indices; neither uses shared-reference parameters.

Whole-array formals carry PPE variable-header flag `0x04`
(`VARIABLE_FLAG_ARRAY_PARAMETER`), independent of static `0x01` and dynamic
storage `0x02`. **Recompile unreleased 4.00 programs using array parameters**:
unmarked formals now explicitly retain the classic calling convention. There
is no compatibility shim to infer which convention an older beta PPE intended;
see the [PPE format](ppe_format.md#entry-header--11-bytes).

Legacy formal arrays are different, even on runtime 400. An implementation
formal such as `INTEGER values(3)` retains rank 1 and upper bound 3 in its
header, without `0x04`; a scalar actual goes into element zero. Only that
element is saved/restored and copied back for `VAR`; the tail persists between
calls and across recursion. These execution rules are derived from PCBoard
source and covered by IcyBoard VM tests. Separate S3 original-runtime probes
now verify indexed target binding, reverse copy-out and recursive parameter
storage; they are not a runtime execution of all DECLARE probes.
Earlier N1–N4 notes must not be read as requiring legacy
headers to be flattened to `dim = 0`.

Below language 400, rank-2/3 implementation formals are rejected at the raw
dimension comma, even if the body does not use them. Multidimensional
`DECLARE` formals remain accepted and do not determine implementation shape;
ordinary multidimensional arrays are unaffected. The
[audit](../compat/DECLARE_AUDIT.md) distinguishes the original rank-2 compiler
probes from generated rank-3 parser coverage and source-derived runtime rules.

Existing 4.00 source that declares arrays with parentheses is
accepted with a migration warning. Square brackets are the canonical 4.00
notation. Formatting preserves authored delimiters, including legacy source;
it does not guess whether an unresolved `name(...)` is an array or a function.
Use the editor's array-bracket migration action for diagnosed legacy syntax.
Decompiler array output uses square brackets for language 400. Older language
versions retain classic parenthesis syntax.

Everything built in that takes an array first may also be written as a member of
that array, whichever reads better at the call site. The two spellings are the
same call, so neither can drift from the other.

| Member | Meaning |
| :--- | :--- |
| `a.Len()` | Total number of elements across all dimensions |
| `a.Len(dim)` | Number of elements in one zero-based dimension |
| `a.Redim(n)` | Same as `REDIM a, n` |
| `a.Redim(n1, n2)` | Same as `REDIM a, n1, n2` |
| `a.Redim(n1, n2, n3)` | Same as `REDIM a, n1, n2, n3` |

```PPL
INTEGER values[10]

PRINTLN values.Len(), " slots"
values.Redim(20)
```

Array-member resolution uses the value's array rank as well as its element type.
Strings and `BYTES` have their own `.Len()` members; other scalar values do not
gain array operations. `Redim` is a statement rather than a function, so it stands on a
line of its own the way `REDIM` does. In language 400 both forms require a
declared array variable and exactly one bound per declared dimension: they
change bounds, not rank. Computed arrays and read-only properties cannot be
redimensioned. Fixed record array fields cannot use either spelling of `REDIM`;
dynamic record array fields support both. `REDIM` allocates fresh default
elements and does not preserve old contents.
`Len()` reports the element count; after `Redim(20)`, it returns 21 and valid
indices are 0 through 20. `Redim(0)` creates one element, not an empty array.
Empty dynamic arrays report zero; assign an empty array of matching type and
rank to clear resizable storage. Bounds, rank and element count are distinct:
`INTEGER matrix[1, 2]` has rank two and six elements, with dimension counts two
and three. An empty return preserves its declared rank.

Record array elements can be assigned with square brackets, including nested
record paths and compound assignments such as `item.rows[0].value += 1`.
This does not make read-only object properties or string-character indices
writable.

In runtime 4.00, `SORT values, indices` produces exactly one index for every
element of the input vector. An empty vector produces an empty index vector;
there is no trailing default index. Existing pre-4.00 PPE behavior is unchanged.

## `CONST` Declaration (3.50)

### Function
Gives a name to a value the compiler works out.

### Syntax
`CONST <type> <name> = <value>`

`type`   The type the value is converted to, written like any other declaration

`name`   The name the value is used under

`value`  An expression of literals and constants declared before it, or an enum
member when the declared type is that enum

### Remarks
A constant stands where a variable would, so it may open a program or a routine,
and one declared in a routine belongs to it. The value takes the place of the
name while compiling and retains its declared conversion and type. A decompiled
PPE therefore shows the value or its explicit conversion, never the constant name.

From language 400, a numeric constant initializer must fit its declared type.
For example, `CONST BYTE N = 257` is a compilation error because `BYTE` ranges
from 0 to 255; `CONST BYTE N = 255` is valid. Negative unsigned initializers,
integer-width overflow, nonfinite floating-point values and overflow of `REAL`
are rejected even for unused constants. Accepted fractional-to-integer conversions
retain the existing truncation behavior: `CONST INTEGER N = 1.5` becomes 1.
Dependent constants and module initializers use that converted value, not the raw
initializer. `CONST STRING` remains unbounded in language 400. Earlier language
versions and ordinary variable assignments retain their existing conversions.

Writing to a constant is an error. A constant, parameter and variable may not
share a name in the same scope, but a local declaration may shadow a global
constant or variable. A constant cannot be passed to a `VAR` parameter - there
is no variable to write back to.

`;$DEFINE` is the other way to name a value: it substitutes text before the
language is read, carries no type and works at any version. `CONST` is typed and
belongs to 3.50.

## `ENUM ... ENDENUM` Declaration (3.50)

### Function
Defines an open nominal integer type and its named values.

### Syntax
```PPL
ENUM Color
	Red
	Green = 5
	Blue
ENDENUM

Color favorite = Color.Green
```

### Remarks
The first implicit value is zero; every later implicit value follows the member
before it. An explicit value must be an integer constant expression. Members
live under the enum name, so `Color.Green` is valid and `Green` alone is not.

Enums are nominal: different enums and plain integers cannot be assigned to or
compared with each other. Equality and inequality are supported. `|` and `&`
perform bitwise integer operations when both operands have the same enum type;
the result retains that type, whether or not it has a declared name.
This is a general enum rule, not an exception for `RegexOptions`. Ordinary
integer/boolean `|` and `&` keep their existing logical behavior.

All enums accept every signed 32-bit integer value. If only `One = 1` and
`Two = 2` are declared, both `One | Two` (3) and `One & Two` (0) are valid.
There is no separate flags declaration: any enum can be used as a bitmask.
An explicit `Bits(64)` is valid even if bit 6 has no declared name. Unknown bits
are preserved, not stripped or mapped to an `Unknown` member.

Operands are evaluated once, left to right. Compound `|=` and `&=` retain the
same nominal type and permit unnamed results, just like ordinary `|` and `&`.
Arithmetic, unary negation and numeric `FOR` counters remain forbidden. These
rules apply uniformly from language 350 onward, including built-in enums.

All enum values also provide `Has(mask) -> BOOLEAN`, where `mask` must have the
same nominal enum type. It tests whether all bits in the mask are present in
the receiver. Receiver and mask are evaluated once, in that order; the method
does not modify either value. A zero mask always returns `TRUE`.

`Has` is equivalent to testing `(value & mask) == mask`, including unnamed
values and unknown bits. With only members `One = 1` and `Two = 2`,
`Bits.One.Has(Bits.Two)` returns `FALSE`; `(Bits.One | Bits.Two).Has(Bits.One)`
returns `TRUE`. Different enum types are not interchangeable. `Has` is available
from language 350 and requires runtime 400; constant-only calls may also be used
in `CONST` declarations.

An enum must have at least one member. Its **first declared member** is the
default, not necessarily zero or the smallest value. This includes scalar
variables, array elements, omitted record fields, fresh routine locals and
function result slots. Array allocation and resizing use the same default.
Aliases with the same numeric value are permitted.

Use `Color(number)` to explicitly convert an `INTEGER` to `Color`, preserving
the number even when no member names it. Non-integer arguments and other enum
types are rejected; integer assignment to an enum still needs the cast. Use
`TOINTEGER(color)` in the other direction. Arithmetic must operate on the
explicit integer representation. Untyped output statements such as `POP` and
`FREAD` cannot write directly into enums: read into an `INTEGER` temporary and
convert explicitly. Printing enum values continues to show their numeric value.

Typed record I/O supports enum fields (including nested records and arrays):
text records use decimal integers and binary records use signed little-endian
32-bit values. `FGetRec` and `FReadRec` preserve unnamed values and restore
their nominal type and default. Malformed integers, overflow and truncated
records still report a file-format error and leave the destination unchanged.

Host enums use exactly the same value rules as user enums. An older program can
store an unknown event or error value, pass it through arrays, records and
routines, and handle it in `CASE ELSE`. Accepting a value does not imply API
support: individual host operations reject unsupported modes, fields, methods
or option bits with their subsystem error before changing state. For example,
`RegexOptions(64)` is a valid value, but `Regex.Compile("x", RegexOptions(64))`
reports `ErrKind.Regex` / `ErrCode.Invalid`. Unknown `MouseMode`, `MouseTracking`
and `EditorMode` inputs report `Invalid`; unknown `GfxBackend` and `HttpMethod`
inputs report `Unsupported`. An unsupported graphics init leaves live surfaces
intact, and an unsupported editor mode leaves the user setting unchanged.

Enum variables, arrays, parameters, function results and record fields retain
their nominal type in runtime 400 PPEs, along with ordered member metadata.
Storage, explicit conversions and bitwise operations require runtime 400 even in language 350;
enum declarations and member constants alone can still target classic runtimes.
The decompiler preserves defaults, unnamed values and explicit conversions.
It uses original type/member names when optional `--debug` data is present,
and synthetic names otherwise. This replaces the earlier beta's closed-value
checks; programs must not rely on unknown numeric values causing a VM error.
Recompile old beta PPEs for the current container and deploy with the updated
runtime. The `IMPT` section binds host types and members by their qualified names
and stored signatures, independently of compact file-local IDs; see the
[PPE format](ppe_format.md).

## `BEGIN ... END` Block (4.00)

### Function
Groups statements into a block. At top level the block is the main program.

### Syntax
```PPL
BEGIN
    <statements>
END
```

### Remarks
Before 400 `BEGIN` was a pseudo label for `;$USEFUNCS` and `END` was the
statement that stops a program. From 400 on the pair is a real block: a `BEGIN`
without a matching `END` is an error, and a program that has a block may not
have statements outside it - only declarations and comments. The block says
where the body is, so it may stand after the routines and `;$USEFUNCS` is no
longer needed. Inside a routine a block only groups statements.

`END` closes a block and nothing else. Use `EXIT` to end a program and `STOP` to
abort one.

## `EXIT` Statement (4.00)

### Function
Ends the program normally.

### Syntax
`EXIT`

### Remarks
`EXIT` is what `END` meant up to 3.50 and compiles to the same instruction, so
the executable is unchanged. The compiler appends the terminating instruction by
itself, which makes a trailing `EXIT` optional.

`STOP` ends the program too, but as an abort: the channel 0 output a script
questionnaire collects is dropped instead of being appended to the answer file.
The decompiler prints the terminating instruction as `EXIT`.
