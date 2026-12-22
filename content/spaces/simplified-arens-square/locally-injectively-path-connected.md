---
value: true
status: lean
lean: TopologyByExample.SimplifiedArensSquare.locallyInjectivelyPathConnectedSpace
---
We show that every basic open neighbourhood $U_\varepsilon(p)$ is injectively path connected in the topology of $X$. Give $U_\varepsilon(p)$ temporarily the Euclidean subspace topology from $\mathbb{R}^2$. As a subset of $\mathbb{R}^2$, $U_\varepsilon(p)$ is star-shaped about $p$: for $p \in S$, it is the intersection of two open rectangles (hence convex), while for $p = L$ or $p = R$, it consists of the corner $p$ together with an open rectangle having $p$ as a vertex, so every straight segment from $p$ to a point of the rectangle lies in the rectangle except at $p$ itself.

Therefore $U_\varepsilon(p)$, with the Euclidean subspace topology, is [injectively path connected](../../theorems/star-convex-implies-injectively-path-connected.md). Because the topology of $X$ is coarser than the Euclidean topology on $X$, the identity map from $U_\varepsilon(p)$ with the Euclidean topology to $U_\varepsilon(p)$ with the subspace topology of $X$ is a continuous bijection. Composing any arc $I \to U_\varepsilon(p)$ in the Euclidean topology with this bijection gives a continuous injection from the compact interval $I$ into the [Hausdorff](t2.md) space $X$, hence an embedding. Thus $U_\varepsilon(p)$ is injectively path connected in $X$, and these basic neighbourhoods form a base of injectively path connected open sets. $\blacksquare$
