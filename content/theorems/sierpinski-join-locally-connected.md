---
name: A Sierpiński join is locally connected when the lower summand is nonempty locally connected
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~arg2.locally-connected
  - result.locally-connected
status: lean
lean: TopologyByExample.SierpinskiJoin.locallyConnectedSpace_of_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.locallyConnectedSpace_of_right"
---
## Statement

If $Y$ is nonempty and [locally connected](../properties/locally-connected.md), then $X \triangleleft Y$ is locally connected.

## Proof

Points of the open subspace $Y$ inherit connected open neighbourhood bases from $Y$. Any open neighbourhood $U$ of $x \in X$ contains all of $Y$; picking $y_0 \in Y$, every point of $U$ either [specialises](../operators/sierpinski-join.md) to $x$ or is specialised to by $y_0$ inside $U$, so $U$ itself is connected. $\blacksquare$
