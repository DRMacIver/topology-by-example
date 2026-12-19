---
name: "Cardinal spectrum of Hausdorff arc-connected spaces with bounded dispersion sets"
kind: general
concerns:
  properties: [arc-connected, t2, totally-disconnected, nondegenerate]
status: lean
lean: TopologyByExample.ArcSize.hausdorff_spectrum
---
## Statement

Call a set with totally disconnected complement a dispersion set.
Let $\lambda$ be infinite. The cardinalities of nondegenerate Hausdorff
arc-connected spaces admitting a dispersion set of size at most $\lambda$
are exactly the cardinals from $\mathfrak c$ to $\lambda^{\aleph_0}$ inclusive.

## Proof

These spaces are path connected and have unique sequential limits,
so lie in the [corresponding cardinal range](dispersion-path-spectrum.md).
Each size in that range has a [Hausdorff arc-connected witness](arc-dispersion-hausdorff-witness.md). $\blacksquare$
