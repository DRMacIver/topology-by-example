---
name: Countability of the homeomorphism group descends from the one-point compactification
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.countable-homeomorphism-group, arg1.countable-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.countableGroup
lean_proof: "(TopologyByExample.HomeoGroups.onePointExtension X).countableGroup"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$
has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md), then so does $X$.

## Proof

Extend each homeomorphism of $X$ by fixing $\infty$. This gives a
homeomorphism since both the map and its inverse preserve open sets
of $X$ and closed compact subsets of $X$.

Distinct maps have distinct extensions. Thus the homeomorphism group
of $X$ injects into a countable set. $\blacksquare$
