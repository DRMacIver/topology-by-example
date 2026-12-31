---
name: A Sierpiński join reflects countable paracompactness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.countably-paracompact
  - arg1.countably-paracompact
status: lean
lean: TopologyByExample.SierpinskiJoin.countablyParacompactSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.countablyParacompactSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [countably paracompact](../properties/countably-paracompact.md), then $X$ is countably paracompact.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and countable paracompactness is closed hereditary. $\blacksquare$
