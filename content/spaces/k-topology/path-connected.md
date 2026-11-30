---
value: false
status: lean
lean: TopologyByExample.KTopology.not_pathPreconnectedSpace
---
We show that no path joins $0$ to $1$. Suppose that $\gamma : [0, 1] \to \mathbb{R}$
is continuous for the K-topology, with $\gamma(0) = 0$ and $\gamma(1) = 1$. The
K-topology is finer than the Euclidean topology, so $\gamma$ is also continuous
for the Euclidean topology, and by the intermediate value theorem its image
$C = \gamma([0, 1])$ contains $[0, 1]$, and so contains $K$.

The image $C$ is compact in the K-topology, as a continuous image of $[0, 1]$.
The set $K$ is closed in the K-topology, since its complement
$\mathbb{R} \setminus K$ is open. So $K = K \cap C$ is a closed subset of the
compact set $C$, and is compact. But $K$ is discrete in its subspace topology:
each $1/n$ has a Euclidean open interval around it that meets $K$ only in
$1/n$, and that interval is open in the K-topology. Since
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md),
$K$ would be finite, which it is not. $\blacksquare$
