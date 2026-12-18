---
name: "Finite generation of abelian fundamental groups in preregular spaces with countable dispersion"
kind: implication
hypotheses: [r1, has-countable-dispersion-set, abelian-fundamental-group]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.CurveRank.r1_dispersion_fg_of_abelian
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [abelian fundamental group](../properties/abelian-fundamental-group.md),
it has [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md),
so it has unique sequential limits. It also inherits a
[countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).
The [projection](kolmogorov-quotient-homotopy-equivalence.md) is a
homotopy equivalence. It preserves fundamental groups up to isomorphism at corresponding
basepoints. Apply the
[unique sequential limits case](unique-limits-dispersion-abelian-fg-pi.md)
to the quotient and transfer the conclusion back to $X$. $\blacksquare$
