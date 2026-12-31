---
name: A Sierpiński join is locally path connected when the lower summand is nonempty locally path connected
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~arg2.locally-path-connected
  - result.locally-path-connected
status: lean
lean: TopologyByExample.SierpinskiJoin.locallyPathConnectedSpace_of_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.locallyPathConnectedSpace_of_right"
---
## Statement

If $Y$ is nonempty and [locally path connected](../properties/locally-path-connected.md), then $X \triangleleft Y$ is locally path connected.

## Proof

Points of the open subspace $Y$ inherit path-connected open neighbourhood bases from $Y$. Any open neighbourhood $U$ of $x \in X$ contains all of $Y$; picking $y_0 \in Y$, every point of $Y$ [specialises](../operators/sierpinski-join.md) to $x$, and $y_0$ specialises to every point of $U \cap X$. If $a$ specialises to $b$, the map equal to $a$ on $[0, 1)$ and to $b$ at $1$ is a path from $a$ to $b$. So every point of $U$ is joined inside $U$ to $x$ or to $y_0$, and $y_0$ is joined to $x$; hence $U$ is path connected. $\blacksquare$
