---
name: Subparacompact P-spaces are ultraparacompact
kind: implication
hypotheses: [p-space, subparacompact]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.PSpace.ultraparacompactSpace
---
## Statement

Every [subparacompact](../properties/subparacompact.md)
[P-space](../properties/p-space.md) is
[ultraparacompact](../properties/ultraparacompact.md).

## Proof

Given an open cover, let $(\mathcal V_n)$ be open refinements such that
each point belongs to just one member of $\mathcal V_n$ for some $n$.
At each point $x$, choose one member of each $\mathcal V_n$ containing
$x$ and let $W_x$ be their intersection. The sets $W_x$ are open by the
P-space property. For a point $y$, choose a stage at which it belongs
to a unique member $V$. Every $W_x$ containing $y$ lies in $V$. Thus
these neighbourhoods form an open
[point-star refinement](../properties/fully-t4.md) of the given cover.

Starting with the given cover $\mathcal U_0$, choose an open point-star
refinement $\mathcal U_{n+1}$ of $\mathcal U_n$ for every $n$. Relate
$x$ and $y$ if they lie together in some member of $\mathcal U_n$ at
each $n$. This is an equivalence relation. For transitivity, if two
members of $\mathcal U_{n+1}$ contain $x,y$ and $y,z$ respectively,
both lie in a single member of $\mathcal U_n$ by the point-star
condition at $y$.

The class of $x$ is the intersection over $n$ of the unions of all
members of $\mathcal U_n$ containing $x$, so it is open. Already the
union at $n=1$ lies in some member of $\mathcal U_0$. Hence the
classes form the desired disjoint refinement. $\blacksquare$
