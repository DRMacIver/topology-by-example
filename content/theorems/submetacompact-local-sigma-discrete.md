---
name: 'Combining local σ-discrete decompositions'
kind: general
concerns:
  properties: [submetacompact, sigma-discrete]
status: lean
lean: TopologyByExample.HalfLineBridges.discrete
---
## Statement

A [submetacompact](../properties/submetacompact.md) space $X$ in which
each point has a [σ-discrete](../properties/sigma-discrete.md)
neighbourhood is σ-discrete.

## Proof

Take open covers $\mathcal V_n$ refining the cover by the interiors of
these neighbourhoods so that for each $x$ the family
$$
F_n(x)=\{V\in\mathcal V_n:x\in V\}
$$
is finite for some $n$. Every $V\in\mathcal V_n$ is σ-discrete, by
intersecting a discrete decomposition of a larger neighbourhood with $V$.

*Decompose the points with a fixed family.* For each $n$ and each finite
family $F$ occurring as $F_n(x)$, choose a member $V$ of $F$.
The family is nonempty since $\mathcal V_n$ covers $X$.
Write $V=\bigcup_{k\in\mathbb N}D_k(n,F)$ with the $D_k(n,F)$ discrete.
Every point $x$ with $F_n(x)=F$ belongs to $V$.

*Reuse the same indices for different families.* For $n,m,k\in\mathbb N$ put
$$
B_{n,m,k}=\{x:|F_n(x)|=m,\ x\in D_k(n,F_n(x))\}.
$$
These sets cover $X$. Fix $x\in B_{n,m,k}$ and write $F=F_n(x)$.
The intersection of the members of $F$ is an open neighbourhood of $x$.
For any $y$ in it with $y\in B_{n,m,k}$, we have $F\subseteq F_n(y)$.
Both families have $m$ members, so $F_n(y)=F$. Thus $y\in D_k(n,F)$.
Intersecting the neighbourhood with one isolating $x$ in $D_k(n,F)$
isolates $x$ in $B_{n,m,k}$. The countably many $B_{n,m,k}$ form the
required discrete decomposition. $\blacksquare$
