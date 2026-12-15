---
name: 'Strong local homogeneity from an open cover'
kind: general
concerns: {properties: [regular, strongly-locally-homogeneous]}
status: lean
lean: TopologyByExample.StronglyLocallyHomogeneousSpace.of_open_cover
---
## Statement

Let $X$ be [regular](../properties/regular.md). If $X$ has an open cover
by [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
subspaces, then $X$ is strongly locally homogeneous.

## Proof

Given $x$ in an open set $W$, take a cover member $U$ about $x$
and a closed neighbourhood $K$ of $x$ contained in $U\cap W$. By strong
local homogeneity in $U$, choose an open $V$ with
$x\in V\subseteq\operatorname{int}K$ such that homeomorphisms of $U$
fixing $U\setminus V$ act transitively on $V$.

Each such homeomorphism extends by the identity outside $U$. On the open
cover $U,X\setminus K$ the two definitions agree, so the extension and
its inverse are continuous. Thus homeomorphisms of $X$ fixing
$X\setminus V$ act transitively on $V$. $\blacksquare$
