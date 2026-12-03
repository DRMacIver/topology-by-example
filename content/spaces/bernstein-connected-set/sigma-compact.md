---
value: false
status: lean
lean: TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
---
Every [compact subset of $A$ is totally disconnected](results/compact-disconnected.md). If $A$ were σ-compact, then since $A$ is [connected](connected.md), the theorem on [connected spaces with compact totally disconnected covers](../../theorems/connected-compact-totally-disconnected-cover.md) would force $A$ to have at most one point. However, the vertical lines $\{0\} \times \mathbb{R}$ and $\{1\} \times \mathbb{R}$ are disjoint nondegenerate closed connected subsets of $\mathbb{R}^2$, so $A$ [meets both of them](results/meets-continua.md) and therefore has at least two points, a contradiction. $\blacksquare$
