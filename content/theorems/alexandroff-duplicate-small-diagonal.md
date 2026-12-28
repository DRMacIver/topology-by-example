---
name: Small diagonals in Alexandroff duplicates of countable extent
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.small-diagonal, arg1.small-diagonal]
  - [~result.small-diagonal, ~result.countable-extent, arg1.countable]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.countable_of_smallDiagonal
lean_proof: >-
  ⟨TopologyByExample.AlexandroffDuplicate.smallDiagonal_reflect,
  TopologyByExample.AlexandroffDuplicate.countable_of_smallDiagonal⟩
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
$D(X)$ has a [small diagonal](../properties/small-diagonal.md),
then so does $X$. If in addition $D(X)$ has
[countable extent](../properties/countable-extent.md), then
$X$ is [countable](../properties/countable.md).

## Proof

The inner inclusion is a continuous injection, so
[the small diagonal property passes to $X$](small-diagonal-injections.md).

The retraction $i\circ p$ onto the inner copy moves precisely the
outer points. These are isolated, so under countable extent the
[set of moved points is countable](small-diagonal-isolated-support.md).
There is one outer point for each point of $X$. $\blacksquare$
