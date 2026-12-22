---
name: Sequentiality in well-filtered $T_D$ spaces from a $\sigma$-locally finite network
kind: implication
hypotheses: [sigma-locally-finite-network, k2-space, well-filtered, t-d]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_network_of_wellFiltered_td
---
## Statement

Suppose $X$ is [compactly generated](../properties/k2-space.md)
and has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ is [well-filtered](../properties/well-filtered.md) and [$T_D$](../properties/t-d.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

For a sequentially closed set $A$, the
[network lemma](compact-subspaces-sigma-network.md) gives compactness
of $A\cap C$ for each compact $C$ and controls subsequential cluster
points in $C$. The [well-filtered closedness argument](compact-tests-well-filtered-td.md)
only uses the compact intersections and sequential closedness. It
therefore makes $A$ closed. $\blacksquare$
