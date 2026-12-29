---
name: Local compactness of a simplicial realisation
kind: general
concerns: {properties: [locally-compact]}
status: lean
lean: TopologyByExample.PL.WeakRealization.locallyCompactSpace_iff_finite_stars
---
## Statement

The [geometric realisation](../glossary/simplicial-complex.md) of a
simplicial complex $K$ is [locally compact](../properties/locally-compact.md)
if and only if each vertex belongs to only finitely many faces.

## Proof

*Finite stars give local compactness.* At each point choose a vertex
of positive weight. Its open star is a neighbourhood contained in a
finite union of compact simplices. The realisation is Hausdorff, so
these compact neighbourhoods [give local compactness](../properties/locally-compact.md).

*Compact neighbourhoods force finite stars.* A compact subset $C$ meets
only finitely many open simplices. To see this, select one point from
each nonempty intersection of $C$ with an open simplex. Every subset
of the selected points is closed in the realisation, since it meets
each closed simplex in a finite set. The selected points therefore form
a closed discrete subspace of $C$ and must be finite.

Every neighbourhood of a vertex meets the relative interior of each
simplex containing that vertex. Taking a compact neighbourhood proves
that only finitely many such simplices occur. $\blacksquare$
