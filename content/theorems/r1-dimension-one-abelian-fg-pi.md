---
name: "Finite generation of abelian fundamental groups in preregular spaces of dimension at most one"
kind: implication
hypotheses: [r1, dim-at-most-one, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.r1_fg_of_abelian
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [abelian fundamental group](../properties/abelian-fundamental-group.md),
it has [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md),
so it is weak Hausdorff. It also inherits the
[dimension bound](kolmogorov-quotient-covering-dimension.md).
The [projection](kolmogorov-quotient-homotopy-equivalence.md) is a
homotopy equivalence. It preserves fundamental groups up to isomorphism at corresponding
basepoints. Apply the
[weak Hausdorff case](weak-hausdorff-dimension-one-abelian-fg-pi.md)
to the quotient and transfer the conclusion back to $X$. $\blacksquare$
