---
name: "Vanishing Euler characteristic from an infinite abelian fundamental group in preregular spaces with countable dispersion"
kind: implication
hypotheses: [r1, has-countable-dispersion-set, path-connected, abelian-fundamental-group, ~finite-fundamental-group]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.CurveRank.r1_dispersion_euler_of_abelian
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [path connected](../properties/path-connected.md) with
[abelian fundamental group](../properties/abelian-fundamental-group.md)
that is [infinite](../properties/finite-fundamental-group.md) at some point,
it has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md),
so it has unique sequential limits. It also inherits a
[countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).
The [projection](kolmogorov-quotient-homotopy-equivalence.md) is a
homotopy equivalence. It preserves
[path connectedness](kolmogorov-quotient-path-connected.md), fundamental
groups and rational homology. Apply the
[unique sequential limits case](unique-limits-dispersion-abelian-infinite-pi-euler.md)
to the quotient and transfer the conclusion back to $X$. $\blacksquare$
