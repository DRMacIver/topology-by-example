---
name: A Sierpiński join is compact when the upper summand is nonempty and compact
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
clauses:
- - ~arg1.compact
  - result.compact
status: lean
lean: TopologyByExample.SierpinskiJoin.compactSpace_of_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.compactSpace_of_left"
---
## Statement

If $X$ is nonempty and [compact](../properties/compact.md), then $X \triangleleft Y$ is compact.

## Proof

Pick $x_0 \in X$. Every open neighbourhood of $x_0$ contains $\{x_0\} \cup Y$, so $\{x_0\} \cup Y$ is compact. Thus $X \triangleleft Y = X \cup (\{x_0\} \cup Y)$ is the union of two compact sets. $\blacksquare$
