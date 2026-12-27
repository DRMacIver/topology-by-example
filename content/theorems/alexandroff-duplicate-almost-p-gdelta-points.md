---
name: "Almost P duplicates over spaces with $G_\\delta$ points"
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.almost-p-space, ~arg1.gdelta-points, arg1.discrete]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.discrete_of_almostP
---
## Statement

Suppose $X$ has [$G_\delta$ points](../properties/gdelta-points.md)
and its [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
is an [almost P-space](../properties/almost-p-space.md).
Then $X$ is [discrete](../properties/discrete.md).

## Proof

The [countable set criterion](alexandroff-duplicate-almost-p-criterion.md)
applied to each singleton makes that singleton open. $\blacksquare$
