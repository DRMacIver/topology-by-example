---
name: A Sierpiński join reflects paracompactness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.paracompact
  - arg1.paracompact
status: lean
lean: TopologyByExample.SierpinskiJoin.paracompactSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.paracompactSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [paracompact](../properties/paracompact.md), then $X$ is paracompact.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and paracompactness is closed hereditary. $\blacksquare$
