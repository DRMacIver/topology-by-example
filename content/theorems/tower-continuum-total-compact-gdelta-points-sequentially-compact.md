---
name: 'Sequential compactness of totally countably compact spaces with $G_\delta$ points under $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [totally-countably-compact, gdelta-points]
conclusion: sequentially-compact
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.CompactSplitting.total_gdelta
lean_proof: >-
  @TopologyByExample.CompactSplitting.total_gdelta X t h1 h2 (TopologyByExample.CompactSplitting.gap_of_tower a1)
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [totally countably compact](../properties/totally-countably-compact.md)
space with [$G_\delta$ points](../properties/gdelta-points.md) is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Cantor's theorem gives $\mathfrak c<2^{\mathfrak c}=2^{\mathfrak t}$.
Each compact subset inherits $G_\delta$ points and hence has
[size at most the continuum](compact-gdelta-points-implies-cardinality-at-most-c.md).
By the [carrier bound](compact-carrier-tree-bound.md) it is sequentially compact.
Every sequence has a subsequence in such a compact set, and there we
can take a further subsequence that converges. $\blacksquare$
