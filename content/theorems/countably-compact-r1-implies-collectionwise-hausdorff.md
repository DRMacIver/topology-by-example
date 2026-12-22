---
name: Countably compact R₁ spaces are collectionwise Hausdorff
kind: implication
hypotheses: [countably-compact, r1]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.QuotientImplications.collectionwiseHausdorffSpace_of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) [R₁](../properties/r1.md) space is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is countably compact](kolmogorov-quotient-countably-compact.md).

A countably compact Hausdorff space [is collectionwise Hausdorff](countably-compact-t2-implies-collectionwise-hausdorff.md), so $X_0$ is. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-collectionwise-hausdorff.md). $\blacksquare$
