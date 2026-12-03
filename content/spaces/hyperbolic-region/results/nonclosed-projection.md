---
name: The first projection of the plane is not closed
status: lean
lean: TopologyByExample.HyperbolicRegion.not_isClosedMap_fst
---
## Statement

The first-coordinate projection $p : \mathbb{R}^2 \to \mathbb{R}$ is not a closed map.

## Proof

The region $A$ is [closed in $\mathbb{R}^2$](closed-subset.md). Its image under $p$ is $\mathbb{R} \setminus \{0\}$: no point $(x, y) \in A$ has $x = 0$ since $xy \ge 1$, and conversely for every $x \ne 0$ the point $(x, 1/x)$ belongs to $A$. This image is not closed in $\mathbb{R}$, because $0$ lies in its closure. $\blacksquare$
