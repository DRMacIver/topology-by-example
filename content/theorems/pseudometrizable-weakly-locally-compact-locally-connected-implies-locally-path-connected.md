---
name: Weakly locally compact, locally connected pseudometrizable spaces are locally path connected
kind: implication
hypotheses: [pseudometrizable, weakly-locally-compact, locally-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.QuotientImplications.locallyPathConnectedSpace_of_pseudoMetrizable
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md), [locally connected](../properties/locally-connected.md) [pseudometrizable](../properties/pseudometrizable.md) space is [locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is pseudometrizable, [the space $X_0$ is metrizable](kolmogorov-quotient-pseudometrizable.md). Like $X$, the quotient [is weakly locally compact](kolmogorov-quotient-weakly-locally-compact.md) and [is locally connected](kolmogorov-quotient-locally-connected.md).

A weakly locally compact metrizable space [is completely metrizable](metrizable-weakly-locally-compact-implies-completely-metrizable.md), and a completely metrizable locally connected space [is locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md). So $X_0$ is locally path connected, and [hence $X$ is too](kolmogorov-quotient-locally-path-connected.md). $\blacksquare$
