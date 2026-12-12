---
name: Finite Cantor–Bendixson rank and disjoint sums
kind: transfer
operator: sum
lean_universe: shared
rule: iff-all
property: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.Factors.ClosedCover.rank_iff
lean_proof: (TopologyByExample.Factors.ClosedCover.sum (X := X) (Y := Y)).rank_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) if and only if both $X$ and $Y$ have finite Cantor–Bendixson rank.

## Proof

The two summands are closed subspaces covering the whole space. A point nonisolated in a subset stays nonisolated upon enlarging the subset. Thus each derivative of a summand lies in the corresponding derivative of the whole space. Conversely, the derivatives of a closed set are closed, since the isolated points form a relatively open set. Taking a derivative commutes with the union of two closed sets. Indeed, a point $x$ in the closure of the union with $x$ removed belongs to the closure of one summand with $x$ removed, hence to that summand and its derivative. By induction every derivative of the whole space is the union of the two corresponding derivatives. Once both have become empty so has the derivative of the whole space. $\blacksquare$
