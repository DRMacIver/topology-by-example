---
name: A Sierpiński join is ultraconnected when the upper summand is nonempty and ultraconnected
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
clauses:
- - ~arg1.ultraconnected
  - result.ultraconnected
status: lean
lean: TopologyByExample.SierpinskiJoin.ultraconnectedSpace_of_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.ultraconnectedSpace_of_left"
---
## Statement

If $X$ is nonempty and [ultraconnected](../properties/ultraconnected.md), then $X \triangleleft Y$ is ultraconnected.

## Proof

Two points in $X$ have meeting closures in the closed subspace $X$; a point $y \in Y$ has all of $X$ in its closure; and for two points of $Y$, any point of the nonempty space $X$ lies in both closures. $\blacksquare$
