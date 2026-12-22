---
name: Normal pseudocompact R₀ spaces are countably compact
kind: implication
hypotheses: [normal, pseudocompact, r0]
conclusion: countably-compact
status: lean
lean: TopologyByExample.QuotientImplications.countablyCompactSpace_of_normal_pseudocompact
---
## Statement

Every [normal](../properties/normal.md) [pseudocompact](../properties/pseudocompact.md) [R₀](../properties/r0.md) space is [countably compact](../properties/countably-compact.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is normal](kolmogorov-quotient-normal.md) and [is pseudocompact](kolmogorov-quotient-pseudocompact.md).

A normal pseudocompact space is [limit point compact](normal-pseudocompact-implies-limit-point-compact.md), and a T₁ limit point compact space [is countably compact](t1-limit-point-compact-implies-countably-compact.md). So $X_0$ is countably compact. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-countably-compact.md). $\blacksquare$
