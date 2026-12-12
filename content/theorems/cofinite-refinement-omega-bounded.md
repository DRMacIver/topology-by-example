---
name: Cofinite refinement preserves ω-boundedness
kind: transfer
operator: cofinite-refinement
clauses:
  - [~arg1.omega-bounded, result.omega-bounded]
status: lean
lean: TopologyByExample.CofiniteRefinement.omegaBounded
---
## Statement

If $X$ is [ω-bounded](../properties/omega-bounded.md), so is its [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$.

## Proof

The original closure of any countable set is compact, hence
[remains compact](cofinite-refinement-compact.md) in the refinement.
The refined closure is a closed subset of this compact set. $\blacksquare$
