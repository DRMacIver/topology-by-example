---
name: Cofinite refinement preserves finiteness of Cantor–Bendixson rank
kind: transfer
operator: cofinite-refinement
clauses:
  - [~arg1.finite-cantor-bendixson-rank, result.finite-cantor-bendixson-rank]
status: lean
lean: TopologyByExample.CofiniteRefinement.finiteRank
---
## Statement

If $X$ has [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md), so does its [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$.

## Proof

At each finite stage the refined derivative is contained in the original
one. The initial sets coincide. For the induction step, any point isolated
in the original derivative is also isolated in each smaller subset still
containing it, even after refinement. Thus when the original derivative
becomes empty the refined one is empty as well. $\blacksquare$
