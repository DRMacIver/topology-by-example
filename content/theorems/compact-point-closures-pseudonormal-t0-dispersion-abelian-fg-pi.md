---
name: 'Finite generation of abelian fundamental groups in pseudonormal T₀ spaces with compact point closures and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, has-countable-dispersion-set, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_of_abelian
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_of_abelian
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_t0 (.inr h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [abelian fundamental groups](../properties/abelian-fundamental-group.md),
then it has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Indistinguishability classes are singletons by the $T_0$ axiom.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
The fundamental groups agree under
[passage to a topology with the same convergent sequences and limits](sequential-equivalence-homotopy-groups.md)
and under homotopy equivalence. In $Y$ every nontrivial abelian
fundamental group is [infinite cyclic](curve-one-circle-cyclic.md).
Thus at most one generator is needed at each basepoint. $\blacksquare$
