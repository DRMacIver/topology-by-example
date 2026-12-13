---
name: Submetrizability and disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: submetrizable
status: lean
lean: TopologyByExample.Factors.sum_submetric_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [submetrizable](../properties/submetrizable.md) if and only if both $X$ and $Y$ are submetrizable.

## Proof

A coarser metrizable topology restricts to a coarser metrizable topology on every subspace. Conversely, use a coarser metrizable topology on each summand and take their disjoint sum. Its topology is coarser than the original and metrizable, for example by bounding the two metrics by $1$ and putting distance $2$ between summands. $\blacksquare$
