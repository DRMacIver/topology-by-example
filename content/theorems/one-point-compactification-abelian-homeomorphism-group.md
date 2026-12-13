---
name: Commutativity of the homeomorphism group descends from the one-point compactification
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.abelian-homeomorphism-group, arg1.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.abelian
lean_proof: "(TopologyByExample.HomeoGroups.onePointExtension X).abelian"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$
has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md), then so does $X$.

## Proof

Extend each homeomorphism of $X$ by fixing $\infty$. This gives a
homeomorphism since both the map and its inverse preserve open sets
of $X$ and closed compact subsets of $X$.

If the extensions of two homeomorphisms commute, restricting their
compositions to the invariant copy of $X$ shows that the original
homeomorphisms commute. $\blacksquare$
