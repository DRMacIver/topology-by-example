---
name: Arcs in coherent pseudoradial spaces with fan tightness and countable dispersion
kind: implication
hypotheses: [t1, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial, path-connected]
conclusion: arc-connected
status: lean
lean: TopologyByExample.DispersionFan.arcs
lean_proof: "TopologyByExample.DispersionFan.arcs (.inl h5)"
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[pseudoradial](../properties/pseudoradial.md)
[$T_1$](../properties/t1.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [path connected](../properties/path-connected.md), it is
[arc connected](../properties/arc-connected.md).

## Proof

Join any two distinct points by a path. Its image is
[Hausdorff](fan-dispersion-hausdorff-images.md) and hence
[contains an arc](hausdorff-path-contains-arc.md) between them. $\blacksquare$
