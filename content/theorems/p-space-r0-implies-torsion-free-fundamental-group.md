---
name: R₀ P-spaces have torsion-free fundamental groups
kind: implication
hypotheses: [p-space, r0]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.QuotientImplications.torsionFreeFundamentalGroupSpace_of_pSpace
---
## Statement

Every [R₀](../properties/r0.md) [P-space](../properties/p-space.md) has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is a P-space](kolmogorov-quotient-p-space.md).

A T₁ P-space [is sequentially discrete](p-space-sequentially-discrete.md), so $X_0$ is [totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md). A totally path disconnected space [has torsion-free fundamental groups](totally-path-disconnected-implies-torsion-free-fundamental-group.md), so $X_0$ does. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-torsion-free-fundamental-group.md). $\blacksquare$
