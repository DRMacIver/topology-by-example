---
name: Countability of compact sets after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
rule: iff-all
property: compact-sets-countable
status: lean
lean: TopologyByExample.CofiniteLayer.compactSetsCountable_iff
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
of $X$ has [only countable compact sets](../properties/compact-sets-countable.md)
if and only if $X$ does.

## Proof

A compact subset of $X$ remains compact in the extension.
Conversely, a compact subset of the extension meets the closed copy
of $X$ in a compact set and has only countably many points outside
that copy. $\blacksquare$
