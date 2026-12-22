---
name: Sequentially closed sets on compact subspaces with a $\sigma$-locally finite network
kind: general
concerns:
  properties: [sigma-locally-finite-network, compact, hereditarily-lindelof]
status: lean
lean: TopologyByExample.CompactRadialLayers.stable_network
---
## Statement

Let $X$ have a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
For every sequentially closed $A\subseteq X$ and compact $C\subseteq X$,
the intersection $A\cap C$ is compact, and every sequence in $A\cap C$
has a subsequence all of whose cluster points in $C$ lie in $A\cap C$.

## Proof

The network restricts to a $\sigma$-locally finite network on $C$.
Since $C$ is compact, it is Lindelöf and thus has a
[countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md).
Hence $C$ is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
The [compact subspace criterion](compact-subspaces-hereditarily-lindelof-tests.md)
now applies. $\blacksquare$
