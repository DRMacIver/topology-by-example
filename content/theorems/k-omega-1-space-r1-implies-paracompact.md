---
name: R₁ $k_{\omega,1}$-spaces are paracompact
kind: implication
hypotheses: [k-omega-1-space, r1]
conclusion: paracompact
status: lean
lean: TopologyByExample.QuotientImplications.paracompactSpace_of_kOmega
---
## Statement

Every [R₁](../properties/r1.md) [$k_{\omega,1}$-space](../properties/k-omega-1-space.md) is [paracompact](../properties/paracompact.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is a $k_{\omega,1}$-space](kolmogorov-quotient-k-omega-1-space.md).

A Hausdorff space [has a KC square](t2-implies-kc-square.md), and a $k_{\omega,1}$-space with a KC square [is paracompact](k-omega-1-space-kc-square-implies-paracompact.md). Hence $X_0$ is paracompact. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-paracompact.md). $\blacksquare$
