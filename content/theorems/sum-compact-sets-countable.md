---
name: Compact subsets of disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: compact-sets-countable
status: lean
lean: TopologyByExample.CompactSetsCountable.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) of $X$ and $Y$ has [only countable compact subsets](../properties/compact-sets-countable.md)
if and only if both summands do.

## Proof

The summands are subspaces, so
[inherit the condition](compact-sets-countable-countable-fibres.md).
Conversely, a compact set meets each summand in a compact set since
the summands are closed. The two intersections are countable, and so
is their union. $\blacksquare$
