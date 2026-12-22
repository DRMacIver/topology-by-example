---
name: "Finite generation of abelian fundamental groups in weak Hausdorff spaces of dimension at most one"
kind: implication
hypotheses: [weak-hausdorff, dim-at-most-one, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.weak_fg_of_abelian
---
## Statement

Let $X$ be a [weak Hausdorff](../properties/weak-hausdorff.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [abelian fundamental group](../properties/abelian-fundamental-group.md),
it has [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

At each point the fundamental group is trivial or, by the
[criterion for infinite cyclicity](curve-one-circle-cyclic.md), infinite
cyclic. Each case gives a finite generating set. $\blacksquare$
