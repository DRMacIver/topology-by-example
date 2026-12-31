---
name: 'Sequential compactness of totally countably compact spaces with $G_\delta$ points under $2^{\aleph_1}>\mathfrak c$'
kind: implication
hypotheses: [totally-countably-compact, gdelta-points]
conclusion: sequentially-compact
axioms: [~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.CompactSplitting.total_gdelta
lean_proof: >-
  @TopologyByExample.CompactSplitting.total_gdelta X t h1 h2 (TopologyByExample.CompactSplitting.gap_of_power a1)
---
## Statement

Assume [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every [totally countably compact](../properties/totally-countably-compact.md)
space with [$G_\delta$ points](../properties/gdelta-points.md) is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

The [tower number](../axioms/tower-number-aleph-one.md) $\mathfrak t$
is at least $\aleph_1$, so
$\mathfrak c<2^{\aleph_1}\le2^{\mathfrak t}$.
Each compact subset inherits $G_\delta$ points and hence has
[size at most the continuum](compact-gdelta-points-implies-cardinality-at-most-c.md).
By the [carrier bound](compact-carrier-tree-bound.md) it is sequentially compact.
Every sequence has a subsequence in such a compact set, and there we
can take a further subsequence that converges. $\blacksquare$
