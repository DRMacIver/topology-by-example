---
name: Pseudometrizable, weakly locally compact, locally connected spaces are locally path connected
kind: implication
hypotheses: [pseudometrizable, weakly-locally-compact, locally-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_pseudoMetrizable_weaklyLocallyCompact
---
## Statement

Every [pseudometrizable](../properties/pseudometrizable.md), [weakly locally compact](../properties/weakly-locally-compact.md) and [locally connected](../properties/locally-connected.md) space is [locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be such a space and let $Y$ be its Kolmogorov quotient. Points at distance zero in $X$ have the same neighbourhoods, so the pseudometric of $X$ induces a metric for the topology of $Y$. The quotient $Y$ is also [weakly locally compact](kolmogorov-quotient-weakly-locally-compact.md) and [locally connected](kolmogorov-quotient-locally-connected.md).

A weakly locally compact metrizable space is [completely metrizable](metrizable-weakly-locally-compact-implies-completely-metrizable.md), and a completely metrizable locally connected space is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md). Hence $Y$ is locally path connected, and [so is $X$](kolmogorov-quotient-locally-path-connected.md). $\blacksquare$
