---
name: Hausdorff neighbourhoods in coherent pseudoradial spaces with fan tightness and countable dispersion
kind: implication
hypotheses: [t1, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial, locally-path-connected, semilocally-simply-connected]
conclusion: locally-hausdorff
status: lean
lean: TopologyByExample.DispersionFan.locallyHausdorff
lean_proof: "TopologyByExample.DispersionFan.locallyHausdorff (.inl h5) h7"
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[pseudoradial](../properties/pseudoradial.md)
[$T_1$](../properties/t1.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then $X$ is [locally Hausdorff](../properties/locally-hausdorff.md).

## Proof

The space is [locally arc connected](fan-dispersion-pseudoradial-local-arcs.md),
so in particular it is locally injectively path connected.
The [factorisation of squares](fan-dispersion-squares.md) now gives
[Hausdorff neighbourhoods](square-factorisation-locally-hausdorff.md). $\blacksquare$
