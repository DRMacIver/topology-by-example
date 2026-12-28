---
name: Cantor sets in the one-point compactification
kind: transfer
operator: one-point-compactification
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.ContainsCantorSet.onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

The copy of $X$ is open and only the point at infinity lies outside it.
Apply the [closed point criterion](cantor-adjoin-closed-point.md). $\blacksquare$
