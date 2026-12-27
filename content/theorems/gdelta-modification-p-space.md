---
name: The $G_\delta$ modification is a P-space
kind: transfer
operator: gdelta-modification
clauses:
  - [result.p-space]
lean_proof: >-
  TopologyByExample.GDeltaModification.pSpace
status: lean
lean: TopologyByExample.GDeltaModification.pSpace
---
## Statement

The [$G_\delta$ modification](../operators/gdelta-modification.md) $X_\delta$ of any space $X$ is a [P-space](../properties/p-space.md).

## Proof

Let $x$ lie in countably many open sets of $X_\delta$.
Inside each of them choose a basic neighbourhood of $x$.
Intersect these neighbourhoods. This still gives a countable
intersection of original open sets, so the intersection of the
given open sets is a neighbourhood of $x$. $\blacksquare$
