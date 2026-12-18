---
name: "Vanishing first homology and finite fundamental groups in preregular spaces"
kind: implication
hypotheses: [r1, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_finite_of_trivial
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ has [trivial first homology](../properties/trivial-first-homology.md),
then it has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

Pass to the [Hausdorff quotient](kolmogorov-quotient-r1.md) by
indistinguishability. It has dimension at most one by the
[retract bound](retract-covering-dimension.md), and its first homology
still vanishes. Its fundamental groups are therefore
[finite](weak-hausdorff-dimension-one-trivial-first-finite-pi.md).
Both homology and fundamental groups are preserved by the
[quotient homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md). $\blacksquare$
