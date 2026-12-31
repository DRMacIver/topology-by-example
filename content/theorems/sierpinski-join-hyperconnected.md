---
name: A Sierpiński join is hyperconnected when the lower summand is nonempty hyperconnected
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~arg2.hyperconnected
  - result.hyperconnected
status: lean
lean: TopologyByExample.SierpinskiJoin.preirreducibleSpace_of_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.preirreducibleSpace_of_right"
---
## Statement

If $Y$ is nonempty and [hyperconnected](../properties/hyperconnected.md), then $X \triangleleft Y$ is hyperconnected.

## Proof

Every nonempty open subset of $X \triangleleft Y$ has nonempty intersection with the nonempty open subspace $Y$: if it meets $Y$ this is immediate, and if it meets $X$ it contains all of $Y$. Any two nonempty open sets in $Y$ intersect, so any two nonempty open sets in $X \triangleleft Y$ intersect. $\blacksquare$
