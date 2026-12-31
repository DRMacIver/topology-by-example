---
name: A completely normal Sierpiński join has a hereditarily connected upper summand
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~result.completely-normal
  - arg1.hereditarily-connected
status: lean
lean: TopologyByExample.SierpinskiJoin.hereditarilyConnectedSpace_of_completelyNormalSpace
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.hereditarilyConnectedSpace_of_completelyNormalSpace (Y := Y)"
---
## Statement

If $Y$ is nonempty and $X \triangleleft Y$ is [completely normal](../properties/completely-normal.md), then $X$ is [hereditarily connected](../properties/hereditarily-connected.md).

## Proof

Let $U, V$ be open subsets of $X$. Then $U \setminus V$ and $V \setminus U$ are separated in the closed subspace $X$ and hence in $X \triangleleft Y$. If both are nonempty, complete normality separates them by disjoint open sets $W_1, W_2$ of $X \triangleleft Y$; both meet $X$ and therefore contain the nonempty set $Y$, a contradiction. Thus $U \subseteq V$ or $V \subseteq U$, so the open sets of $X$ form a chain and $X$ is hereditarily connected. $\blacksquare$
