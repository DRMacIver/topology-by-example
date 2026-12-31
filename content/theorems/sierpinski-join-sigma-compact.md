---
name: A Sierpiński join is σ-compact when the upper summand is nonempty and σ-compact
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
clauses:
- - ~arg1.sigma-compact
  - result.sigma-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.sigmaCompactSpace_of_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.sigmaCompactSpace_of_left"
---
## Statement

If $X$ is nonempty and [$\sigma$-compact](../properties/sigma-compact.md), then $X \triangleleft Y$ is $\sigma$-compact.

## Proof

Pick $x_0 \in X$. Cover $X$ by compact sets $K_1, K_2, \dots$; adjoining the compact set $K_0 = \{x_0\} \cup Y$ covers $X \triangleleft Y$ by countably many compact sets. $\blacksquare$
