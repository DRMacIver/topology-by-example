---
name: 'Torsion-free integral homology in pseudonormal spaces with compact point closures, dimension at most one and a torsion homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, torsion-homeomorphism-group, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CurveRank.Reduction.torsionFreeHomology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.torsionFreeHomology
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_torsion (.inl h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Suppose the [homeomorphism group](../properties/torsion-homeomorphism-group.md) is a torsion group.
Then $X$ has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

Every class of indistinguishable points is
[countable](torsion-homeomorphism-group-countable-classes.md) by the hypothesis on homeomorphisms.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
The [integral homology of $Y$ is torsion-free](weak-hausdorff-dimension-one-torsion-free-homology.md).
The equivalence induces an isomorphism in each degree. $\blacksquare$
