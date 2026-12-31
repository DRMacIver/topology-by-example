---
name: A Sierpiński join reflects $\sigma$-compactness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.sigma-compact
  - arg1.sigma-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.sigmaCompactSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.sigmaCompactSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [$\sigma$-compact](../properties/sigma-compact.md), then $X$ is $\sigma$-compact.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and $\sigma$-compactness is closed hereditary. $\blacksquare$
