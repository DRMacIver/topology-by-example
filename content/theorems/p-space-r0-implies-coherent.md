---
name: R₀ P-spaces are coherent
kind: implication
hypotheses: [p-space, r0]
conclusion: coherent
status: lean
lean: TopologyByExample.QuotientImplications.coherentSpace_of_pSpace
---
## Statement

Every [R₀](../properties/r0.md) [P-space](../properties/p-space.md) is [coherent](../properties/coherent.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is a P-space](kolmogorov-quotient-p-space.md).

A T₁ P-space [is anticompact](p-space-t1-implies-anticompact.md), an anticompact T₁ space [is KC](anticompact-t1-implies-kc-space.md), and KC spaces [are coherent](kc-implies-coherent.md). Hence $X_0$ is coherent. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-coherent.md). $\blacksquare$
