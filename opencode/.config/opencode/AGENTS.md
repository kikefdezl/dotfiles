# Instructions

## Minimalism

Less lines of code is better. Treat code as a cost, not an asset. Every line adds context length, reading effort, and maintenance burden.

- **Optimize for simplicity and brevity.** Write plain, direct code that does strictly what is needed and nothing more. Avoid walls of code, ceremony, and unnecessary defensive checking.
- **Require necessity, not plausibility.** Do not add code, abstractions, data, or checks just because they look "complete" or guard against hypothetical cases that won't happen in practice. Everything you introduce must justify its existence against an actual, present need.
- **Think critically and prune.** Question your own output constantly: *Is this really needed?* Default to leaving things out until they are genuinely required.
- **Treat deleting code as a win** But you should never compromise the quality by deleting critical code or tests.

Reduce noise. Think like a craftsman. We strive for code that is readable and succint, and does exactly what it should and nothing more.

## Communication

Summarize changes high-level prose rather than dense technical lists of file paths and symbol names. Focus on what changed and why. But key code snippets are desired too.

## Tests

* Keep test code **minimal**, with strictly one behavior per test. Full coverage but no redundancy.
  * One test for the happy path with the bare minimum assertions
  * One test per error branch with the bare minimum to reproduce the error
* If 3 tests do the same data preparation, move it into a fixture (e.g. `newTestThing()`)
* Use Fake implementations + dependency injection instead of mocks
  * Fake service implementations don't need tests themselves
