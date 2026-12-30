---
name: Closed compact Hausdorff subspaces in coherent compactly generated spaces
kind: general
concerns:
  properties: [t1, coherent, k2-space, compact, t2]
status: lean
lean: TopologyByExample.EmbeddedArcs.closed_of_compact_hausdorff
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$T_1$](../properties/t1.md) [$k_2$-space](../properties/k2-space.md).
Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
subspace $C$ of $X$ is closed in $X$.

## Proof

Let $f\colon K\to X$ be continuous, with $K$ compact Hausdorff.
The set $R=\{(t,c)\in K\times C:f(t)=c\}$ is closed.
Indeed, if $f(t)\ne c$, the inverse image of $X\setminus\{c\}$ is
an open neighbourhood of $t$. By regularity of $K$ it contains a
closed neighbourhood $N$ of $t$. The compact sets $f[N]$ and $C$
are saturated since $X$ is $T_1$. By coherence their intersection is
compact, hence closed in $C$. Thus
$\operatorname{int}N\times(C\setminus f[N])$ is an open neighbourhood
of $(t,c)$ missing $R$.

Projection onto $K$ is closed since $C$ is compact. The projection
of $R$ is $f^{-1}[C]$, which is therefore closed.
The $k_2$ property gives closedness of $C$ in $X$. $\blacksquare$
