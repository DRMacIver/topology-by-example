---
name: The torsion property of the homeomorphism group descends from the one-point compactification
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.torsion-homeomorphism-group, arg1.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.ExtendsAction.torsion
lean_proof: "(TopologyByExample.HomeoGroups.onePointExtension X).torsion"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$
has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md), then so does $X$.

## Proof

Extend each homeomorphism of $X$ by fixing $\infty$. This gives a
homeomorphism since both the map and its inverse preserve open sets
of $X$ and closed compact subsets of $X$.

If a positive power of the extension is the identity, its restriction
to the invariant copy of $X$ shows that the same power of the original
homeomorphism is the identity. $\blacksquare$
