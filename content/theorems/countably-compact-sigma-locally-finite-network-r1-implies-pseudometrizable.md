---
name: Countably compact R₁ spaces with a σ-locally finite network are pseudometrizable
kind: implication
hypotheses: [countably-compact, sigma-locally-finite-network, r1]
conclusion: pseudometrizable
status: lean
lean: TopologyByExample.QuotientImplications.pseudoMetrizableSpace_of_countablyCompact_network
---
## Statement

Every [countably compact](../properties/countably-compact.md) [R₁](../properties/r1.md) space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md) is [pseudometrizable](../properties/pseudometrizable.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is countably compact](kolmogorov-quotient-countably-compact.md) and [has a σ-locally finite network](kolmogorov-quotient-sigma-locally-finite-network.md).

The space $X_0$ has a [countable network](countably-compact-sigma-locally-finite-network-implies-countable-network.md), so $X_0$ is [hereditarily separable](countable-network-implies-hereditarily-separable.md). Being T₁ with a σ-locally finite network it is a [van Douwen D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md), and a hereditarily separable van Douwen D-space [is Lindelöf](hereditarily-separable-van-douwen-d-space-implies-lindelof.md). Being countably compact and Lindelöf, $X_0$ is compact. A compact Hausdorff space with a countable network [is second countable](compact-hausdorff-countable-network-second-countable.md), and a compact Hausdorff second countable space is metrizable. So $X_0$ is metrizable, and therefore [$X$ is pseudometrizable](kolmogorov-quotient-pseudometrizable.md). $\blacksquare$
