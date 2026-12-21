---
property: aspherical
value: true
when: [acyclic, t0, aspherical]
status: lean
lean: TopologyByExample.BeadChain.aspherical
lean_proof: "by have := h_acyclic.pathConnected; have := h_t0; have := h_aspherical; exact TopologyByExample.BeadChain.aspherical p"
---
Each block is path connected and aspherical by the
[deformation onto its copy of $X$](acyclic.md). Build a finite
interval of blocks by adjoining one block at a time. The old union
and the new block are open, with just one common point. In the order
complex of their [$T_0$ union](t0.md) each simplex lies on one side,
since the least point of a chain belongs to an open upper set containing
the whole chain. The complex is thus a wedge of connected aspherical
complexes, hence aspherical. The comparison between finite spaces and
their order complexes gives the same conclusion for the union.

Every map from a sphere has compact image, so its image lies in
a finite interval of blocks. In dimensions at least two the map is
already nullhomotopic there. $\blacksquare$
