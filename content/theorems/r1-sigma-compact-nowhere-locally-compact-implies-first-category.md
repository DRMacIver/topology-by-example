---
name: Nowhere locally compact σ-compact R₁ spaces are meagre
kind: implication
hypotheses: [r1, sigma-compact, nowhere-locally-compact]
conclusion: ~second-category
status: lean
lean: TopologyByExample.QuotientCoverTests.meagre
lean_proof: not_not_intro TopologyByExample.QuotientCoverTests.meagre
---
## Statement

Every [nowhere locally compact](../properties/nowhere-locally-compact.md)
[σ-compact](../properties/sigma-compact.md) [R₁](../properties/r1.md)
space is [meagre](../properties/second-category.md). If it is also
[Baire](../properties/baire.md), it is empty.

## Proof

Let $q:X\to Q$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
map. For any compact $K\subseteq X$, the image $q(K)$ is compact and
therefore closed because $Q$ is [Hausdorff](kolmogorov-quotient-r1.md).
Its inverse image is [compact](kolmogorov-quotient-hemicompact.md)
and closed, so it contains $\overline K$ and has empty interior.
Thus $K$ is nowhere dense.

The space is a countable union of these nowhere dense sets. Since
[every nonempty Baire space is of second category](baire-nonempty-implies-second-category.md),
the Baire case forces $X$ to be empty. $\blacksquare$
