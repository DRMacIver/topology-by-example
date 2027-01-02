---
name: A disjoint sum is quasi-metrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: quasi-metrizable
status: lean
lean: TopologyByExample.QuasiMetrizableSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [quasi-metrizable](../properties/quasi-metrizable.md) if and only if both summands are.

## Proof

Truncate each quasi-metric at one and set distances between summands equal to one. The triangle inequality holds within each summand and across summands, and small balls stay inside a summand. Conversely, restrict a compatible quasi-metric to each summand. $\blacksquare$
