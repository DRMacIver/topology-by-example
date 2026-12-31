---
name: A Sierpiński join is separable when the lower summand is nonempty separable
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~arg2.separable
  - result.separable
status: lean
lean: TopologyByExample.SierpinskiJoin.separableSpace_of_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.separableSpace_of_right"
---
## Statement

If $Y$ is nonempty and [separable](../properties/separable.md), then $X \triangleleft Y$ is separable.

## Proof

Since $Y$ is nonempty, every countable dense subset $D$ of $Y$ is nonempty. Every nonempty open set of $X \triangleleft Y$ meets $Y$ in a nonempty open set and therefore meets $D$, so $D$ is countable and dense in $X \triangleleft Y$. $\blacksquare$
