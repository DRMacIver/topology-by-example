---
name: A disjoint sum is convergently strongly Choquet iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) if and only if both summands are.

## Proof

Play in the summand of the first mark, intersecting the first move with that open summand. All later moves stay there, and its neighbourhood bases are neighbourhood bases in the sum. Conversely, play confined to one open summand forces all replies and the resulting limit to stay there. $\blacksquare$
