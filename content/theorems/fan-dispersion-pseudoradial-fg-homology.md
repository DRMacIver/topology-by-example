---
name: Finite generation of homology in coherent pseudoradial spaces with fan tightness and countable dispersion
kind: implication
hypotheses: [r0, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.DispersionFan.fg_homology
lean_proof: "TopologyByExample.DispersionFan.fg_homology (.inl h5)"
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[pseudoradial](../properties/pseudoradial.md)
[$R_0$](../properties/r0.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
then it has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

By [coherence and fan tightness](fan-dispersion-compact-factor.md),
maps to $X$ from compact locally connected metrizable spaces factor
up to homotopy through Hausdorff spaces of dimension at most one.
Apply the [compact factorisation test](compact-curve-test-homotopy.md).
The integral homology groups in degrees at least two therefore vanish.
If $X$ is nonempty, the group in degree zero is infinite cyclic and
the group in degree one is the abelianisation of a finitely generated
group. The empty space has zero homology in every degree. $\blacksquare$
