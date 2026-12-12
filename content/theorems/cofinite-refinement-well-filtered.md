---
name: Well-filteredness of the cofinite refinement implies well-filteredness of the space
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.well-filtered, arg1.well-filtered]
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectWellFilteredSpace
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[well-filtered](../properties/well-filtered.md), then $X$ is well-filtered.

## Proof

Consider a nonempty filtered family of compact saturated sets in $X$ with intersection
inside an open set $U$. These sets are still [compact](cofinite-refinement-compact.md)
and saturated in the refinement, and $U$ is still open. Hence one member is contained
in $U$. $\blacksquare$
