---
property: rationally-acyclic
value: true
when: [no-plane]
status: lean
lean: TopologyByExample.TorsionPrisms.rational
lean_proof: "(TopologyByExample.TorsionPrisms.rational m o).mpr h_no_plane"
---
The only positive [integral homology](homology.md) of either $K$ or
$D$ is a single group of order two. Tensoring with $\mathbb Q$ kills
it. The [suspension $T$](../../../spaces/suspended-projective-plane/rationally-acyclic.md)
also has the rational homology of a point, so the Künneth formula over
$\mathbb Q$ gives the same for $K\times T$. The spaces are
[path connected](connected.md) and [retract by deformation to $Y$](../index.md).
$\blacksquare$
