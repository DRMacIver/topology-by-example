---
name: The topology is coarser than the Euclidean topology
status: lean
lean: TopologyByExample.OverlappingInterval.continuous_ofIcc
order: 3
---
## Statement

The identity map from $[-1, 1]$ with the Euclidean topology to $X$ is continuous.

## Proof

It suffices to check that the preimage of each generating interval is open in the
Euclidean topology, and the intervals $[-1, b)$ and $(a, 1]$ are open in the
Euclidean topology of $[-1, 1]$. $\blacksquare$
