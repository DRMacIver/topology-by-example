---
name: Projective covering properties on closed Gδ subsets
kind: general
concerns: {properties: [normal, perfectly-normal, projectively-sigma-compact, projectively-menger, projectively-hurewicz, projectively-rothberger, projectively-gamma]}
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.closed_gdelta
---
## Statement

In a [normal](../properties/normal.md) space, each of the following
properties passes to closed $G_\delta$ subspaces. The properties are
[projective σ-compactness](../properties/projectively-sigma-compact.md),
the [projective Menger](../properties/projectively-menger.md),
[projective Hurewicz](../properties/projectively-hurewicz.md) and
[projective Rothberger](../properties/projectively-rothberger.md) properties,
and the [projective γ property](../properties/projectively-gamma.md). In a [perfectly normal](../properties/perfectly-normal.md)
space they therefore pass to all closed subspaces.

## Proof

Write the subspace as a closed set $S=\bigcap_n U_n$ with each $U_n$
open in $X$. By [Urysohn’s lemma](urysohns-lemma.md), choose continuous
functions $z_n:X\to[0,1]$ equal to zero on $S$ and one off $U_n$.
The map $z=(z_n)_n$ has zero fibre exactly $S$.

Take a continuous surjection $f:S\to Y$ onto a separable metrizable space.
Embed $Y$ into $\mathbb R^{\mathbb N}$ by $e$ and extend the coordinates
of $e\circ f$ by the Tietze extension theorem to obtain a continuous
map $g:X\to\mathbb R^{\mathbb N}$. In the separable metrizable image
$(z,g)[X]$, the closed subspace with first coordinate zero is precisely
$\{0\}\times e[Y]$, homeomorphic to $Y$.

Thus it suffices that the property tested on images passes to closed
subspaces. For σ-compactness intersect the compact pieces with the
closed subspace. For Menger, Rothberger and
[Hurewicz selection](hurewicz-inducing-closed-range.md), extend each
cover by adjoining the complement to its members, make selections and
restrict back. The [γ property](gamma-space-inducing-closed-range.md)
passes to closed subspaces in the same way. Finally, every closed set
in a perfectly normal space is a
[$G_\delta$](perfectly-normal-iff-normal-closed-g-delta.md). $\blacksquare$
