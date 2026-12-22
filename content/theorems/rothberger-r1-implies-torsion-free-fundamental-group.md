---
name: Rothberger R₁ spaces have torsion-free fundamental groups
kind: implication
hypotheses: [rothberger, r1]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.QuotientImplications.torsionFreeFundamentalGroupSpace_of_rothberger
---
## Statement

Every [Rothberger](../properties/rothberger.md) [R₁](../properties/r1.md) space has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is Rothberger](kolmogorov-quotient-rothberger.md).

A Hausdorff Rothberger space [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md), so $X_0$ is. A totally path disconnected space [has torsion-free fundamental groups](totally-path-disconnected-implies-torsion-free-fundamental-group.md), so $X_0$ does. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-torsion-free-fundamental-group.md). $\blacksquare$
