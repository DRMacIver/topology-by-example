---
name: Torsion-free fundamental groups in coherent pseudoradial spaces with fan tightness and countable dispersion
kind: implication
hypotheses: [r0, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.DispersionFan.torsionFree
lean_proof: "TopologyByExample.DispersionFan.torsionFree (.inl h5)"
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[pseudoradial](../properties/pseudoradial.md)
[$R_0$](../properties/r0.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

By [coherence and fan tightness](fan-dispersion-compact-factor.md),
maps to $X$ from compact locally connected metrizable spaces factor
up to homotopy through Hausdorff spaces of dimension at most one.
Apply the [compact factorisation test](compact-curve-test-homotopy.md).
In particular each fundamental group is torsion-free. $\blacksquare$
