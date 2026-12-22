---
name: Compact R₁ spaces with a countable network are pseudometrisable
kind: implication
hypotheses: [compact, countable-network, r1]
conclusion: pseudometrizable
status: lean
lean: TopologyByExample.QuotientImplications.pseudoMetrizableSpace_of_compact_countableNetwork
---
## Statement

Every [compact](../properties/compact.md) [R₁](../properties/r1.md) space with a [countable network](../properties/countable-network.md) is [pseudometrisable](../properties/pseudometrizable.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is compact](kolmogorov-quotient-compact.md) and [has a countable network](kolmogorov-quotient-countable-network.md).

A compact Hausdorff space with a countable network [is second countable](compact-hausdorff-countable-network-second-countable.md), and a compact Hausdorff second countable space is metrisable. So $X_0$ is metrisable. Since $X_0$ is metrisable, [$X$ is pseudometrisable](kolmogorov-quotient-pseudometrizable.md). $\blacksquare$
