---
property: rationally-acyclic
value: false
when: [plane]
status: lean
lean: TopologyByExample.TorsionPrisms.rational
lean_proof: "fun h ↦ ((TopologyByExample.TorsionPrisms.rational m o).mp h) h_plane"
---
Compose the [retraction to $K\times P$](../index.md) with projection
to $P$. Fixing a point of $K$ and height zero gives a section. Thus the
[nonzero second rational homology of $P$](../../../spaces/complex-projective-plane/rationally-acyclic.md)
injects into that of the space. $\blacksquare$
