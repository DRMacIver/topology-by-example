---
name: A normal Sierpiński join has an ultraconnected upper summand
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~result.normal
  - arg1.ultraconnected
status: lean
lean: TopologyByExample.SierpinskiJoin.ultraconnectedSpace_of_normalSpace
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.ultraconnectedSpace_of_normalSpace (Y := Y)"
---
## Statement

If $Y$ is nonempty and $X \triangleleft Y$ is [normal](../properties/normal.md), then $X$ is [ultraconnected](../properties/ultraconnected.md).

## Proof

Given $x_1, x_2 \in X$, their closures $F_1, F_2$ in $X$ are closed in $X \triangleleft Y$. If $F_1$ and $F_2$ were disjoint, normality of $X \triangleleft Y$ would give disjoint open sets $U \supseteq F_1$ and $V \supseteq F_2$. Each meets $X$ and therefore contains the nonempty set $Y$, a contradiction. $\blacksquare$
