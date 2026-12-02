---
name: A weakly locally compact lexicographic cone has a compact original space
kind: transfer
operator: pathless-cone
clauses:
  - [~result.weakly-locally-compact, arg1.compact]
lean: TopologyByExample.PathlessCone.compactSpace_of_weaklyLocallyCompactSpace
lean_proof: fun h ↦ by let := h; exact TopologyByExample.PathlessCone.compactSpace_of_weaklyLocallyCompactSpace
status: lean
---
## Statement

If the uniform cone with lexicographic height over $X$ is weakly locally
compact, then $X$ is compact.

## Proof

Let $N$ be a compact neighbourhood of the apex. It contains
$\{v\}\cup\bigl(X\times(0_K,\varepsilon)\bigr)$ for some $\varepsilon>0_K$.
Choose $0_K<t<\varepsilon$. The set $X\times\{t\}$ is the fibre of the
height map over $t$, so it is closed, and it lies in $N$; hence it is
compact. The map $x\mapsto(x,t)$ is an embedding of $X$ onto this set, so
$X$ is compact. $\blacksquare$
