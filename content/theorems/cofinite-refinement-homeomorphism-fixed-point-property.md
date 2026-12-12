---
name: Homeomorphism fixed points and cofinite refinement
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.homeomorphism-fixed-point-property, arg1.homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectHomeomorphismFixedPointProperty
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ has the
[homeomorphism fixed-point
property](../properties/homeomorphism-fixed-point-property.md), so does $X$.

## Proof

Each homeomorphism of $X$ remains a homeomorphism of the refinement with exactly the
same fixed points. $\blacksquare$
