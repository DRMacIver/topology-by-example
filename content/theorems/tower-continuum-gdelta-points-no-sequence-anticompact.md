---
name: 'Anticompactness with $G_\delta$ points and no convergent injections under $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [gdelta-points, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.CompactSplitting.anti_gdelta
lean_proof: >-
  @TopologyByExample.CompactSplitting.anti_gdelta X t h1 h2 (TopologyByExample.CompactSplitting.gap_of_tower a1)
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every space with [$G_\delta$ points](../properties/gdelta-points.md)
and no [injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Cantor's theorem gives $\mathfrak c<2^{\mathfrak c}=2^{\mathfrak t}$.
Each compact subset inherits $G_\delta$ points and hence has
[size at most the continuum](compact-gdelta-points-implies-cardinality-at-most-c.md).
By the [carrier bound](compact-carrier-tree-bound.md) it is sequentially compact.
An infinite compact subset would therefore yield a sequence of distinct
points with a convergent subsequence. $\blacksquare$
