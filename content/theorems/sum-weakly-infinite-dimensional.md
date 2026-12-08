---
name: A disjoint sum is weakly infinite-dimensional iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.sum_weaklyInfiniteDimensional_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md) if and only if both $X$ and $Y$ are weakly infinite-dimensional.

## Proof

Partitions in $X \sqcup Y$ split independently across the two clopen summands $X$ and $Y$. $\blacksquare$
