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

Let $N$ be a compact neighbourhood of the apex. By the definition of the
topology of the cone, $N$ contains
$\{v\}\cup\bigl(X\times(0_K,\varepsilon)\bigr)$ for some $\varepsilon>0_K$.
Since $K$ is densely ordered, there is $t$ with $0_K<t<\varepsilon$.

The set $X\times\{t\}$ is the fibre over $t$ of the height map, which is
continuous and $\{t\}$ is closed in $K$, so the fibre is closed in the cone. It lies in $N$, so it is a closed
subset of a compact set and is therefore compact. The map $x\mapsto(x,t)$ is
a homeomorphism of $X$ onto $X\times\{t\}$, so $X$ is compact. $\blacksquare$
