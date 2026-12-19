---
name: Sequentiality in well-filtered compactly generated R₀ spaces with a $\sigma$-locally finite network
kind: implication
hypotheses: [k2-space, well-filtered, r0, sigma-locally-finite-network]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_network_of_wellFiltered_r0
lean_proof: "@TopologyByExample.CompactRadialLayers.sequential_network_of_wellFiltered_r0 X t h1 h2 h3 h4"
---
## Statement

Let $X$ be [compactly generated](../properties/k2-space.md),
[well-filtered](../properties/well-filtered.md) and [R₀](../properties/r0.md).
If $X$ has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

For every sequentially closed $A\subseteq X$ and every compact
$C\subseteq X$, the [network lemma](compact-subspaces-sigma-network.md)
gives compactness of $A\cap C$. Hence $A$ is
[closed](compact-tests-well-filtered-r0.md). $\blacksquare$
