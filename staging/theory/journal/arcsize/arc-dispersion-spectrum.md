---
name: "Cardinal spectrum of arc-connected spaces with bounded dispersion sets"
kind: general
concerns:
  properties: [arc-connected, totally-disconnected, nondegenerate]
status: lean
lean: TopologyByExample.ArcSize.spectrum
---
## Statement

Call a set with totally disconnected complement a dispersion set.
Fix an infinite cardinal $\lambda$. The cardinalities of nondegenerate
[arc-connected](../properties/arc-connected.md) spaces admitting a dispersion
set of size at most $\lambda$ are precisely
$$
\mathfrak c\le\kappa\le 2^{(\lambda^{\aleph_0})}.
$$

## Proof

A [single arc](arc-connected-continuum-lower.md) gives the lower bound.
The [families of convergent sequences](arc-dispersion-sequence-bound.md)
give the upper one. [Trees with closed discrete sets of labels](arc-dispersion-large-witness.md)
realise every size between them. $\blacksquare$
