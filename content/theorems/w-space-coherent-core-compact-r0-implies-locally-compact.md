---
name: Coherent core-compact R₀ W-spaces are locally compact
kind: implication
hypotheses: [w-space, coherent, core-compact, r0]
conclusion: locally-compact
status: lean
lean: TopologyByExample.QuotientImplications.locallyCompactSpace_of_wSpace
---
## Statement

Every [coherent](../properties/coherent.md), [core-compact](../properties/core-compact.md) [R₀](../properties/r0.md) [W-space](../properties/w-space.md) is [locally compact](../properties/locally-compact.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is a $W$-space](kolmogorov-quotient-w-space.md), [is coherent](kolmogorov-quotient-coherent.md) and [is core-compact](kolmogorov-quotient-core-compact.md).

A T₁ space is a [$d$-space](t1-implies-d-space.md). Hence $X_0$ is [locally compact](coherent-core-compact-d-space-w-space-implies-locally-compact.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-locally-compact.md). $\blacksquare$
