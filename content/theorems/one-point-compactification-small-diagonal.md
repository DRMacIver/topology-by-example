---
name: Small diagonals at infinity
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.small-diagonal, arg1.small-diagonal]
  - [~arg1.compact-sets-countable, ~result.small-diagonal, arg1.countable]
status: lean
lean: TopologyByExample.SmallDiagonal.of_onePoint
lean_proof: '⟨TopologyByExample.SmallDiagonal.of_onePoint, TopologyByExample.SmallDiagonal.countable_of_onePoint⟩'
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
of $X$ has a [small diagonal](../properties/small-diagonal.md), then $X$
has a small diagonal, and if in addition
[every compact subset of $X$ is countable](../properties/compact-sets-countable.md),
then $X$ is countable.

## Proof

The inclusion of $X$ is a [continuous injection](small-diagonal-injections.md).
Every open neighbourhood of the added point omits only a compact subset
of $X$. If all such subsets are countable, the
[cocountable neighbourhood criterion](small-diagonal-cocountable-point.md)
makes the compactification countable, and so $X$ is countable. $\blacksquare$
