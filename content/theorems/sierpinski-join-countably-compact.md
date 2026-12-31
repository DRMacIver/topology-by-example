---
name: A Sierpiński join is countably compact when the upper summand is nonempty and countably compact
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
clauses:
- - ~arg1.countably-compact
  - result.countably-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.countablyCompactSpace_of_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.countablyCompactSpace_of_left"
---
## Statement

If $X$ is nonempty and [countably compact](../properties/countably-compact.md), then $X \triangleleft Y$ is countably compact.

## Proof

Pick $x_0 \in X$. The subspace $X$ is countably compact and $\{x_0\} \cup Y$ is compact, hence countably compact, so their union $X \triangleleft Y$ is countably compact. $\blacksquare$
