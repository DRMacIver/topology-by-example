---
name: A countable closed discrete cover gives subparacompactness
kind: general
concerns:
  properties: [subparacompact]
status: lean
lean: TopologyByExample.subparacompact_of_closed_discrete_cover
---
## Statement

If $X=\bigcup_{n\in\mathbb N} D_n$ and each $D_n$ is closed and discrete
in $X$, then $X$ is [subparacompact](../properties/subparacompact.md).

## Proof

Let $\mathcal U$ be an open cover of $X$. Fix $n$. The singletons of
points of $D_n$ form a pairwise disjoint family of closed sets, since
every subset of $D_n$ is closed in $D_n$ and hence in $X$. This family
is locally finite. Indeed, for each $x\in X$ the open neighbourhood
$X\setminus(D_n\setminus\{x\})$ meets at most one of its members.

Each singleton lies in a member of $\mathcal U$, so there is an
[open cover $\mathcal V_n$ refining $\mathcal U$ with order one on $D_n$](order-one-on-disjoint-closed-family.md).
As the sets $D_n$ cover $X$, every point belongs to exactly one member
of $\mathcal V_n$ for some $n$. $\blacksquare$
