---
name: Local arc connectivity in coherent pseudoradial spaces with fan tightness and countable dispersion
kind: implication
hypotheses: [t1, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial, locally-path-connected]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.DispersionFan.local_arcs
lean_proof: "TopologyByExample.DispersionFan.local_arcs (.inl h5)"
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[pseudoradial](../properties/pseudoradial.md)
[$T_1$](../properties/t1.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md),
then $X$ is [locally arc connected](../properties/locally-arc-connected.md).

## Proof

Take any open path connected neighbourhood. Every path between
distinct points there has [Hausdorff image](fan-dispersion-hausdorff-images.md)
and so [contains an arc](hausdorff-path-contains-arc.md) joining
its endpoints in the same neighbourhood. $\blacksquare$
