---
name: Rothberger R₁ spaces have finite fundamental groups
kind: implication
hypotheses: [rothberger, r1]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.QuotientImplications.finiteFundamentalGroupSpace_of_rothberger
---
## Statement

Every [Rothberger](../properties/rothberger.md) [R₁](../properties/r1.md) space has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is Rothberger](kolmogorov-quotient-rothberger.md).

A Hausdorff Rothberger space [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md), so $X_0$ is. A totally path disconnected space [has finite fundamental groups](totally-path-disconnected-implies-finite-fundamental-group.md), so $X_0$ does. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-finite-fundamental-group.md). $\blacksquare$
