---
name: R₀ P-spaces are well-filtered
kind: implication
hypotheses: [p-space, r0]
conclusion: well-filtered
status: lean
lean: TopologyByExample.QuotientImplications.wellFilteredSpace_of_pSpace
---
## Statement

Every [R₀](../properties/r0.md) [P-space](../properties/p-space.md) is [well-filtered](../properties/well-filtered.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is a P-space](kolmogorov-quotient-p-space.md).

A T₁ P-space [is anticompact](p-space-t1-implies-anticompact.md), and anticompact spaces [are well-filtered](anticompact-implies-well-filtered.md). Hence $X_0$ is well-filtered. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-well-filtered.md). $\blacksquare$
