---
name: A Sierpiński join reflects sequential compactness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.sequentially-compact
  - arg1.sequentially-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.seqCompactSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.seqCompactSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [sequentially compact](../properties/sequentially-compact.md), then $X$ is sequentially compact.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and sequential compactness is closed hereditary. $\blacksquare$
