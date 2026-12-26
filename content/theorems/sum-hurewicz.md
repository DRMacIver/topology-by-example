---
name: Hurewicz selection in disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is [Hurewicz](../properties/hurewicz.md)
if and only if both summands are Hurewicz.

## Proof

Each summand is a [closed subspace](hurewicz-inducing-closed-range.md).
Conversely, restrict the given covers to each summand and make
[indexed selections](hurewicz-indexed-selections.md) separately.
Together the two finite sets of labels in each round eventually cover every point. $\blacksquare$
