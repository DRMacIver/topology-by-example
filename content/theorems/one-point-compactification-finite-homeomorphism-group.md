---
name: Finiteness of the homeomorphism group descends from the one-point compactification
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.finite-homeomorphism-group, arg1.finite-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.finiteGroup
lean_proof: "(TopologyByExample.HomeoGroups.onePointExtension X).finiteGroup"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$
has a [finite homeomorphism group](../properties/finite-homeomorphism-group.md), then so does $X$.

## Proof

Extend each homeomorphism of $X$ by fixing $\infty$. This gives a
homeomorphism since both the map and its inverse preserve open sets
of $X$ and closed compact subsets of $X$.

Distinct maps have distinct extensions, so only finitely many maps
are possible if the larger space has finite homeomorphism group. $\blacksquare$
