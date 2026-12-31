---
name: A Sierpiński join reflects separability to the lower summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.separable
  - arg2.separable
status: lean
lean: TopologyByExample.SierpinskiJoin.separableSpace_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.separableSpace_right (X := X)"
---
## Statement

If $X \triangleleft Y$ is [separable](../properties/separable.md), then $Y$ is separable.

## Proof

If $D$ is countable and dense in $X \triangleleft Y$, then $D \cap Y$ is countable and meets every nonempty open subset of $Y$, because open subsets of $Y$ are open in $X \triangleleft Y$. $\blacksquare$
