---
name: Locally compact locally Hausdorff spaces with a σ-locally finite network are locally metrizable
kind: implication
hypotheses: [locally-compact, locally-hausdorff, sigma-locally-finite-network]
conclusion: locally-metrizable
status: lean
lean: TopologyByExample.NetworkCompactTests.locallyMetrizable
---
## Statement

Every [locally compact](../properties/locally-compact.md),
[locally Hausdorff](../properties/locally-hausdorff.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [locally metrizable](../properties/locally-metrizable.md).

## Proof

Fix $x$ and take a Hausdorff neighbourhood $U$ of $x$. Local compactness
gives a compact neighbourhood $K$ of $x$ contained in $U$. As a subspace of
$U$, the space $K$ is Hausdorff, so it is
[metrizable](sigma-locally-finite-network-compact-hausdorff-subspaces.md).
$\blacksquare$
