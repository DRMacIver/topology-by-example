---
name: Periodicity of the homeomorphism group of a cofinite refinement
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.torsion-homeomorphism-group, arg1.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectTorsionHomeomorphismGroup
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ has a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md), then so
does $X$.

## Proof

An original homeomorphism is also a homeomorphism of the refinement, and the same
positive iterate is the identity in both spaces. $\blacksquare$
