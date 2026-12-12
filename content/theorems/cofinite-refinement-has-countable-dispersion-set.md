---
name: Cofinite refinement preserves countable dispersion sets
kind: transfer
operator: cofinite-refinement
clauses:
  - [~arg1.has-countable-dispersion-set, result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.CofiniteRefinement.countableDispersion
---
## Statement

If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md), so does its [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$.

## Proof

Keep the same countable set. Any connected subset of its complement in
$R(X)$ is connected in $X$ by continuity of the identity map, so contains
at most one point. $\blacksquare$
