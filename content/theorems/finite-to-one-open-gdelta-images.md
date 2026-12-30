---
name: 'Finite-to-one open maps send Gδ sets to Gδ sets'
kind: general
concerns:
  properties: [gdelta-space]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.image_gdelta
---
## Statement

If $f:X\to Y$ is open and finite-to-one, then $f[A]$ is
$G_\delta$ whenever $A\subseteq X$ is $G_\delta$.

## Proof

Take countably many open supersets $V_n$ of $A$ recovering
[its trace on each fibre](finite-to-one-gdelta-traces.md).
Then $f[A]=\bigcap_n f[V_n]$. Indeed a fibre missing $A$ misses
some $V_n$, and a fibre meeting $A$ meets all $V_n$.
All sets on the right are open. $\blacksquare$
