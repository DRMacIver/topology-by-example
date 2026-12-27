---
name: "Disjoint sums and $\\Delta$-spaces"
kind: transfer
operator: sum
rule: iff-all
property: delta-set-space
status: lean
lean: TopologyByExample.DeltaSetSpace.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) is a [$\Delta$-space](../properties/delta-set-space.md)
if and only if both summands are $\Delta$-spaces.

## Proof

Both inclusions are [continuous injections](delta-set-space-continuous-injections.md),
giving necessity. The converse is the [sum theorem](delta-set-space-topological-sums.md)
with two summands. $\blacksquare$
