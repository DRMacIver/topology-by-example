---
name: 'Finite generation of integral homology from the fundamental group in collectionwise Hausdorff T₀ spaces with compact point closures and a countable dispersion set'
kind: implication
hypotheses: [compact-point-closures, t0, collectionwise-hausdorff, has-countable-dispersion-set, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.CurveRank.Reduction.fg_homology
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.fg_homology
    (TopologyByExample.CompactPointClosures.rank_cwh h1 (.inr h4))
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) [$T_0$](../properties/t0.md)
space with [compact point closures](../properties/compact-point-closures.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [path connected](../properties/path-connected.md) with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md),
then it has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

Use the [graph of closed specialisation](compact-point-closures-collectionwise-hausdorff-circle-test.md)
to compare $X$ with the Hausdorff space $Y$ of closed points.
The refinement preserves paths since the interval is metrizable.
It also preserves [fundamental groups](sequential-equivalence-homotopy-groups.md)
and [singular homology](sequential-equivalence-singular-homology.md).
The homotopy equivalence from the refined space to $Y$ preserves
path connectedness and both kinds of groups.
Thus $Y$ has [finitely generated homology](unique-limits-dispersion-fg-pi-homology.md).
The same follows for $X$. $\blacksquare$
