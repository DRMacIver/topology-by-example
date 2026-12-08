---
name: A disjoint sum is countable-dimensional iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: countable-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.sum_countableDimensional_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [countable-dimensional](../properties/countable-dimensional.md) if and only if both $X$ and $Y$ are countable-dimensional.

## Proof

Countable covers of $X$ and $Y$ by zero-dimensional subspaces combine into a countable cover of $X \sqcup Y$ by zero-dimensional subspaces, and conversely any such cover restricts to each summand. $\blacksquare$
