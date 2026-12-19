---
name: A compact neighbourhood bounds the dimension of a locally compact group
kind: general
status: lean
lean: TopologyByExample.LocalGroup.coveringDimLe_of_compact_neighbourhood
concerns:
  properties: [locally-compact, t2, admits-topological-group-structure, finite-dimensional]
---
## Statement

Let $G$ be a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group. If a compact
neighbourhood $X$ of $1$ has [covering dimension](../properties/finite-dimensional.md)
at most $d$, then so does $G$.

## Proof

The set $B=X\cap X^{-1}$ is a symmetric compact neighbourhood of
$1$. It generates the subgroup $H=\bigcup_{n\ge 0}B^n$, where $B^n$
consists of all products of $n$ elements of $B$. Thus $H$ is
[$\sigma$-compact](../properties/sigma-compact.md) and hence
[Lindelöf](../properties/lindelof.md). It is open since each $h\in H$
lies in $h\operatorname{int}B\subseteq H$. Its other left cosets
are also open, so $H$ is closed.

The closed subspace $H\cap X$ of $X$ has covering dimension at most $d$.
Indeed, extend a finite open cover to open sets of $X$, adding
$X\setminus H$ to each set, shrink on $X$ and restrict back.
Countably many translates of $H\cap X$ cover $H$ since the interiors
of all its translates in $H$ cover $H$. The group $H$ is regular and
Lindelöf, hence normal. The
[countable closed sum theorem](covering-dimension-countable-closed-sum.md)
applied to these compact translates bounds its dimension by $d$.

For any finite open cover of $G$, restrict it to each left coset of
$H$ and shrink there with multiplicity at most $d+1$. Take the union
of the resulting open sets for each original cover member. The cosets
are open and disjoint, so this is an open shrinking with multiplicity
at most $d+1$. $\blacksquare$
