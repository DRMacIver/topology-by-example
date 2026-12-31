---
name: A Sierpiński join reflects ultraconnectedness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.ultraconnected
  - arg1.ultraconnected
status: lean
lean: TopologyByExample.SierpinskiJoin.ultraconnectedSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.ultraconnectedSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [ultraconnected](../properties/ultraconnected.md), then $X$ is ultraconnected.

## Proof

If $x_1, x_2 \in X$, any point $z \in X \triangleleft Y$ in the intersection of their closures cannot lie in $Y$ because no point of $X$ [specialises](../operators/sierpinski-join.md) to a point of $Y$. Hence $z \in X$, and since $X$ is a closed subspace, $z$ lies in the closures of $\{x_1\}$ and $\{x_2\}$ in $X$. $\blacksquare$
