---
name: Asphericity in coherent pseudoradial spaces with fan tightness and countable dispersion
kind: implication
hypotheses: [r0, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial]
conclusion: aspherical
status: lean
lean: TopologyByExample.DispersionFan.aspherical
lean_proof: "TopologyByExample.DispersionFan.aspherical (.inl h5)"
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[pseudoradial](../properties/pseudoradial.md)
[$R_0$](../properties/r0.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

By [coherence and fan tightness](fan-dispersion-compact-factor.md),
maps to $X$ from compact locally connected metrizable spaces factor
up to homotopy through Hausdorff spaces of dimension at most one.
Apply the [compact factorisation test](compact-curve-test-homotopy.md).
Thus all higher homotopy groups vanish. $\blacksquare$
