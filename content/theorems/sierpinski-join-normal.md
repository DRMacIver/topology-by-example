---
name: A Sierpiński join is normal when the upper summand is nonempty and ultraconnected
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
clauses:
- - ~arg1.ultraconnected
  - result.normal
status: lean
lean: TopologyByExample.SierpinskiJoin.normalSpace_of_ultraconnectedSpace
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.normalSpace_of_ultraconnectedSpace"
---
## Statement

If $X$ is nonempty and [ultraconnected](../properties/ultraconnected.md), then $X \triangleleft Y$ is [normal](../properties/normal.md).

## Proof

Since $X$ is nonempty and ultraconnected, $X \triangleleft Y$ is [ultraconnected](sierpinski-join-ultraconnected.md), and every [ultraconnected space is normal](ultraconnected-implies-normal.md). $\blacksquare$
