---
name: Dimension two for the surface and one for the attached intervals
status: lean
lean: TopologyByExample.ChartGood.dimensions
order: 40
---
## Statement

[Good’s Dowker manifold](../index.md) has [covering dimension](../../../properties/dim-at-most-one.md) two
and needs exactly three [zero-dimensional](../../../properties/zero-dimensional.md)
subspaces to cover it. The union $E$ of the attached intervals has
dimension one and splits into two zero-dimensional subspaces.

## Proof

By [plane factorization](plane-factorization.md), any continuous map
into a finite-dimensional real vector space factors through its
restriction to an open copy of the plane. Since the plane has dimension two,
the [factorization criterion](../../../theorems/dimension-preserving-factorization.md)
and [normality](../normal.md) give $\dim X\le2$.

On $E$ the longitude $\pi_1$ has the intervals $I_\alpha$ as its
nonempty fibres, each with the ordinary interval topology. Each point
is in an open stage meeting only countably many fibres. Thus $E$
[splits into two zero-dimensional pieces](../../../theorems/line-fibre-pieces.md).
The strip is [covered by three](../../../theorems/ordered-product-three-pieces.md).
As $E=\pi_2^{-1}(\{1\})$ is a closed $G_\delta$ and the surface
is locally second countable, we can
[match the pieces](../../../theorems/zero-dimensional-pieces-closed-gdelta.md)
to cover $X$ with three.

To bound $\dim E$, extend any continuous $f:E\to\mathbb R^m$ to the
surface by Tietze’s theorem. The map $r$ from the proof of
[plane factorization](plane-factorization.md) for this extension
sends $E$ into $E\cap X_{\alpha+1}$ and satisfies $f\circ r|_E=f$.
The latter subspace $E\cap X_{\alpha+1}$ is metrizable and second
countable. Its [two zero-dimensional pieces give dimension at most
one](../../../theorems/dimension-from-zero-dimensional-cover.md).
The factorization criterion applied to $E$ now gives $\dim E\le1$.

A nondegenerate connected interval in $E$ precludes dimension zero.
A closed square in any plane stage is compact, hence closed in $X$,
and has dimension two. This gives the lower bound on $\dim X$ and
also rules out a cover by two zero-dimensional subspaces, since such
a cover of the square would give it dimension at most one. $\blacksquare$
