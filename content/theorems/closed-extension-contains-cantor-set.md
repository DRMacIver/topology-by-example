---
name: Cantor sets in the closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.ClosedExtension.containsCantor_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

The new point is isolated and its complement is a closed copy of $X$.
Apply the [isolated complement criterion](cantor-isolated-complement.md). $\blacksquare$
