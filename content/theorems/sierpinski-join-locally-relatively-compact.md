---
name: A locally relatively compact Sierpiński join has a compact upper summand
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~result.locally-relatively-compact
  - arg1.compact
status: lean
lean: TopologyByExample.SierpinskiJoin.compactSpace_of_locallyRelativelyCompactSpace
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.compactSpace_of_locallyRelativelyCompactSpace (Y := Y)"
---
## Statement

If $Y$ is nonempty and $X \triangleleft Y$ is [locally relatively compact](../properties/locally-relatively-compact.md), then $X$ is [compact](../properties/compact.md).

## Proof

If $X$ is empty, it is compact. Otherwise fix $x_0 \in X$, and let $K$ be a closed compact neighbourhood of $x_0$ in $X \triangleleft Y$. Then $K$ contains the nonempty set $Y$; since every point of $X$ lies in $\overline{Y}$ and $K$ is closed, $X \subseteq K$. Hence $X$ is a closed subset of the compact set $K$ and therefore compact. $\blacksquare$
