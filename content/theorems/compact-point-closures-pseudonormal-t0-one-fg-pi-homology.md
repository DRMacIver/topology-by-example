---
name: 'Finite generation of integral homology from the fundamental group in pseudonormal T₀ spaces with compact point closures and dimension at most one'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, dim-at-most-one, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_homology
    (TopologyByExample.CompactPointClosures.rank_pseudo h1
    TopologyByExample.CompactPointClosures.fibres_t0 (.inl h4))
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then it has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

Indistinguishability classes are singletons by the $T_0$ axiom.
The [retraction in the Kolmogorov quotient](pseudonormal-compact-points-curve-test.md)
gives a homotopy equivalence to a Hausdorff space $Y$.
Homotopy equivalence preserves path connectedness and fundamental
groups. Thus $Y$ has [finitely generated homology](weak-hausdorff-dimension-one-fg-pi-homology.md).
By homotopy invariance the same holds for $X$. $\blacksquare$
