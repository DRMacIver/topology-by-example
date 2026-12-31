---
name: 'Finite-to-one open maps send Gδ sets to Gδ sets'
kind: general
concerns:
  properties: [gdelta-space]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.image_gdelta
---
## Statement

Let $f:X\to Y$ be an open map, not necessarily continuous, with
every fibre $f^{-1}(y)$ finite. If $A\subseteq X$ is a
[$G_\delta$ set](../glossary/g-delta-and-f-sigma-sets.md), then
$f[A]$ is a $G_\delta$ set in $Y$.

## Proof

Take countably many open supersets $V_n$ of $A$ recovering
[its trace on each fibre](finite-to-one-gdelta-traces.md).
Then $f[A]=\bigcap_n f[V_n]$. Indeed a fibre missing $A$ misses
some $V_n$, and a fibre meeting $A$ meets all $V_n$.
All sets on the right are open. $\blacksquare$
