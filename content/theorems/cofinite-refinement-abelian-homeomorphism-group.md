---
name: Commutativity of the homeomorphism group of a cofinite refinement
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.abelian-homeomorphism-group, arg1.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectAbelianHomeomorphismGroup
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md), then so
does $X$.

## Proof

Any two original homeomorphisms commute since they are also homeomorphisms of the
refinement. $\blacksquare$
