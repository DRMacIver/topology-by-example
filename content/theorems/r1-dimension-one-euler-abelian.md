---
name: "Vanishing Euler characteristic and commutativity of the fundamental group in preregular spaces of dimension at most one"
kind: implication
hypotheses: [r1, dim-at-most-one, path-connected, euler-characteristic-zero]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.r1_abelian_of_euler
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
it has [abelian fundamental group](../properties/abelian-fundamental-group.md).

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md),
so it is weak Hausdorff. It also inherits the
[dimension bound](kolmogorov-quotient-covering-dimension.md).
The [projection](kolmogorov-quotient-homotopy-equivalence.md) is a
homotopy equivalence. It preserves
[path connectedness](kolmogorov-quotient-path-connected.md), fundamental
groups and rational homology. Apply the
[weak Hausdorff case](weak-hausdorff-dimension-one-euler-abelian.md)
to the quotient and transfer the conclusion back to $X$. $\blacksquare$
