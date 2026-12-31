---
name: 'Anticompactness with $G_\delta$ points and no convergent injections under $2^{\aleph_1}>\mathfrak c$'
kind: implication
hypotheses: [gdelta-points, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
axioms: [~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.CompactSplitting.anti_gdelta
lean_proof: >-
  @TopologyByExample.CompactSplitting.anti_gdelta X t h1 h2 (TopologyByExample.CompactSplitting.gap_of_power a1)
---
## Statement

Assume [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every space with [$G_\delta$ points](../properties/gdelta-points.md)
and no [injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

The [tower number](../axioms/tower-number-aleph-one.md) $\mathfrak t$
is at least $\aleph_1$, so
$\mathfrak c<2^{\aleph_1}\le2^{\mathfrak t}$.
Each compact subset inherits $G_\delta$ points and hence has
[size at most the continuum](compact-gdelta-points-implies-cardinality-at-most-c.md).
By the [carrier bound](compact-carrier-tree-bound.md) it is sequentially compact.
An infinite compact subset would therefore yield a sequence of distinct
points with a convergent subsequence. $\blacksquare$
