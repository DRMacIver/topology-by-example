---
value: false
status: lean
lean: TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
---
We find a path joining the distinct points $1$ and $2$. Let
$\gamma(t) = 1 + t$ for $t \in [0, 1]$. As a map to the Euclidean line, $\gamma$
is continuous, and its values are not $0$. Since
[the identity map from the Euclidean line to the K-topology is continuous at every point other than $0$](results/euclidean-away-from-zero.md),
$\gamma$ is also continuous as a map to $\mathbb{R}$ with the K-topology, being
the composite of the Euclidean-continuous $\gamma$ with that identity map, which is
continuous at each of its values. So $\gamma$ is a path from $\gamma(0) = 1$ to
$\gamma(1) = 2$. $\blacksquare$
