---
name: Second countable σ-compact R₁ spaces are developable
kind: implication
hypotheses: [second-countable, sigma-compact, r1]
conclusion: developable
status: lean
lean: TopologyByExample.QuotientImplications.developable_of_sigmaCompact
---
## Statement

Every [second countable](../properties/second-countable.md) [σ-compact](../properties/sigma-compact.md) [R₁](../properties/r1.md) space is [developable](../properties/developable.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is second countable](kolmogorov-quotient-second-countable.md) and [is σ-compact](kolmogorov-quotient-sigma-compact.md).

A second countable σ-compact Hausdorff space [is developable](second-countable-t2-sigma-compact-implies-developable.md), so $X_0$ is. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-developable.md). $\blacksquare$
