---
property: aspherical
value: false
when: [product]
status: lean
lean: TopologyByExample.TorsionPrisms.asph
lean_proof: "fun h ↦ h_product ((TopologyByExample.TorsionPrisms.asph m o).mp h)"
---
Both [the suspension $T$](../../../spaces/suspended-projective-plane/simply-connected.md)
and [the plane $P$](../../../spaces/complex-projective-plane/simply-connected.md)
are simply connected. Their second homology groups are
[$\mathbb Z/2$](../../../spaces/suspended-projective-plane/torsion-free-homology.md)
and [$\mathbb Z$](../../../spaces/complex-projective-plane/torsion-free-homology.md)
respectively. Hurewicz identifies these with their second homotopy groups.
By the [retraction to $Y$](../index.md) and projection onto the second
factor, fixing a point in $K$ for a section, the corresponding group
injects into the second homotopy group of the whole space. $\blacksquare$
