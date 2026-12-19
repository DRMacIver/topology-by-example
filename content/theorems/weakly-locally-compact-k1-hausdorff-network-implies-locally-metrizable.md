---
name: 'Weakly locally compact $k_1$-Hausdorff spaces with a σ-locally finite network are locally metrizable'
kind: implication
hypotheses: [weakly-locally-compact, k1-hausdorff, sigma-locally-finite-network]
conclusion: locally-metrizable
status: lean
lean: TopologyByExample.NetworkCompactTests.locallyMetrizable_of_weaklyLocallyCompact
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [locally metrizable](../properties/locally-metrizable.md).

## Proof

Each point has a compact neighbourhood $K$. The $k_1$-Hausdorff condition
makes every such $K$ Hausdorff. Since the ambient space has a σ-locally
finite network, [$K$ is metrizable](sigma-locally-finite-network-compact-hausdorff-subspaces.md).
$\blacksquare$
