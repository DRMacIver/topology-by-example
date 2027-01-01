---
name: 'Finite generation of abelian fundamental groups in pseudonormal spaces with compact point closures, a countable dispersion set and a torsion homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, torsion-homeomorphism-group, has-countable-dispersion-set, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_of_abelian
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_of_abelian
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_torsion (.inr h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose the [homeomorphism group](../properties/torsion-homeomorphism-group.md) is a torsion group.
If $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Every class of indistinguishable points is
[countable](torsion-homeomorphism-group-countable-classes.md) by the hypothesis on homeomorphisms.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
The fundamental groups agree under
[passage to a topology with the same convergent sequences and limits](sequential-equivalence-homotopy-groups.md)
and under homotopy equivalence. In $Y$ every nontrivial abelian
fundamental group is [infinite cyclic](curve-one-circle-cyclic.md).
Thus at most one generator is needed at each basepoint. $\blacksquare$
