---
name: Core-compact R₁ spaces with a σ-locally finite network are locally pseudometrizable
kind: implication
hypotheses: [core-compact, sigma-locally-finite-network, r1]
conclusion: locally-pseudometrizable
status: lean
lean: TopologyByExample.QuotientImplications.locallyPseudoMetrizableSpace_of_coreCompact_network
---
## Statement

Every [core-compact](../properties/core-compact.md) [R₁](../properties/r1.md) space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md) is [locally pseudometrizable](../properties/locally-pseudometrizable.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is core-compact](kolmogorov-quotient-core-compact.md) and [has a σ-locally finite network](kolmogorov-quotient-sigma-locally-finite-network.md).

The Hausdorff space $X_0$ is [sober](t2-implies-sober.md), hence [well-filtered](sober-implies-well-filtered.md), and a well-filtered core-compact space [is locally compact](well-filtered-core-compact-implies-locally-compact.md). A locally compact locally Hausdorff space with a σ-locally finite network [is locally metrizable](locally-compact-locally-hausdorff-network-implies-locally-metrizable.md), so $X_0$ is [locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-locally-pseudometrizable.md). $\blacksquare$
