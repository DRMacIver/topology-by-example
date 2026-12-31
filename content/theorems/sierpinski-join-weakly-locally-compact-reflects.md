---
name: A Sierpiński join reflects weak local compactness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.weakly-locally-compact
  - arg1.weakly-locally-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.weaklyLocallyCompactSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.weaklyLocallyCompactSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [weakly locally compact](../properties/weakly-locally-compact.md), then $X$ is weakly locally compact.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and weak local compactness is closed hereditary. $\blacksquare$
