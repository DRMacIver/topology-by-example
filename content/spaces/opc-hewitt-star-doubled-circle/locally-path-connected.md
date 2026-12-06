---
value: true
status: lean
lean: TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
---
## Proof

Because $Y$ is an open subspace of $X$ and [$Y$ is locally path connected](../hewitt-star-doubled-circle/locally-path-connected.md), every point of $Y$ has a neighbourhood basis of path-connected open sets in $X$.

For any open neighbourhood $W$ of $\infty$ in $X$ and any point $a \in W \cap Y$, the set $U = W \cap Y$ is open in $Y$ and $a$ has an end of some corkscrew $c_i$ attached to it. Constructing the corkscrew-ray path inside $c_i^{-1}(U)$ joins $a$ to $\infty$ by a path inside $W$. Thus $W$ itself is path connected, so $X$ is locally path connected. $\blacksquare$
