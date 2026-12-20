---
value: true
status: lean
lean: TopologyByExample.MarkedSheets.MarkerTripleSum.compactOpenHomeoGroup
---
## Proof

Write $[K,U]$ for the set of homeomorphisms carrying the compact set $K$ into the open set $U$. These sets form a subbasis. Let $L$ be the union of the six translates of $K$ by constant permutations. It is compact, contains $K$ and is invariant under every homeomorphism by the [description of the action](results/sheet-action.md).

For inversion, $g^{-1}\in[K,U]$ holds precisely when $g\in[L\setminus U,X\setminus K]$. The latter is open since $L\setminus U$ is compact and $K$ is closed.

Suppose $f\circ g\in[K,U]$. Choose an open $V$ containing $g(K)$ whose closure lies in $f^{-1}(U)$, using regularity and compactness of $g(K)$. Then $[L\cap\overline V,U]$ and $[K,V]$ are neighbourhoods of $f$ and $g$ respectively. Every member of the second carries $K$ into $L\cap V$ by invariance. Following it by any member of the first carries $K$ into $U$, proving continuity of composition. $\blacksquare$
