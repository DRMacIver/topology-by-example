---
name: A disjoint sum is completely quasi-metrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: completely-quasi-metrizable
status: lean
lean: TopologyByExample.CompletelyQuasiMetrizableSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [completely quasi-metrizable](../properties/completely-quasi-metrizable.md) if and only if both summands are.

## Proof

Use the [sum quasi-metric](sum-quasi-metrizable.md) with Smyth-complete distances on the summands. A forward Cauchy sequence eventually stays in one summand and therefore has a symmetric limit there. Conversely each summand is closed, so a symmetric limit of a sequence in it remains in it. $\blacksquare$
