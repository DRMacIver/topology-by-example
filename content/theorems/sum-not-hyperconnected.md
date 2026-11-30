---
name: A disjoint sum of two nonempty spaces is not hyperconnected
kind: transfer
operator: sum
clauses:
  - [~result.hyperconnected]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.not_preirreducibleSpace_sum
---
## Statement

If $X$ and $Y$ are nonempty, then $X \sqcup Y$ is not [hyperconnected](../properties/hyperconnected.md).

## Proof

The summands $X$ and $Y$ are disjoint open subsets of $X \sqcup Y$, and both are nonempty. $\blacksquare$

The condition is needed: $X \sqcup \emptyset$ is homeomorphic to $X$, which may be hyperconnected, for instance a one-point space.
