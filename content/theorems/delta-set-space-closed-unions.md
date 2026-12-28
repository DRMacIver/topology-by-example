---
name: "Countable closed unions of $\\Delta$-spaces"
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.of_closed_iUnion
---
## Statement

A countable union of closed [$\Delta$-spaces](../properties/delta-set-space.md)
is a $\Delta$-space.

## Proof

Write $X=\bigcup_i S_i$ for the closed cover. Restrict an arbitrary
increasing countable cover $(H_n)$ to each $S_i$. Take
[closed refinements](delta-set-space-closed-cover-criterion.md)
$F_{ij}\subseteq H_j\cap S_i$ covering $S_i$. The $F_{ij}$
are closed in $X$. At index $n$ use the finite union of all
$F_{ij}$ with $i,j\le n$. It lies in $H_n$, and together these
unions cover $X$. $\blacksquare$
