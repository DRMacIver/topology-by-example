---
name: Open extensions preserve weak first countability
kind: transfer
operator: open-extension
rule: all-implies
property: weakly-first-countable
status: lean
lean: TopologyByExample.OpenExtension.weaklyFirstCountable
---
## Statement

The [open extension](../operators/open-extension.md) of a
[weakly first countable](../properties/weakly-first-countable.md) space
is weakly first countable.

## Proof

Keep the same decreasing sequence of weak base sets at each old point.
At the new point use the constant sequence equal to the entire extension.
The old tests say exactly that the trace of a set on the old space is open.
The new test says that any set containing the new point must be the whole
space. Together these characterize openness in the extension. $\blacksquare$
