---
name: A Sierpiński join is weakly locally compact when the upper summand is nonempty and weakly locally compact
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
clauses:
- - ~arg1.weakly-locally-compact
  - result.weakly-locally-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.weaklyLocallyCompactSpace_of_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.weaklyLocallyCompactSpace_of_left"
---
## Statement

If $X$ is nonempty and [weakly locally compact](../properties/weakly-locally-compact.md), then $X \triangleleft Y$ is weakly locally compact.

## Proof

Pick $x_0 \in X$. Every $y \in Y$ has the compact neighbourhood $\{x_0\} \cup Y$. For $x \in X$, if $K$ is a compact neighbourhood of $x$ in $X$, then $K \cup \{x\} \cup Y$ is compact and is a neighbourhood of $x$ in $X \triangleleft Y$. $\blacksquare$
