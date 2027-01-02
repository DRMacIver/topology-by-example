---
name: A disjoint sum is quasi-Polish iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: quasi-polish
status: lean
lean: TopologyByExample.QuasiPolishSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [quasi-Polish](../properties/quasi-polish.md) if and only if both summands are.

## Proof

Combine the [complete quasi-metric on the sum](sum-completely-quasi-metrizable.md) with the union of the two countable bases. Conversely, each summand inherits both properties by restriction, since it is closed. $\blacksquare$
