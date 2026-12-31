---
name: 'Dimension at most one from a small set meeting nontrivial continua'
kind: general
concerns:
  properties: [dim-at-most-one, normal, sigma-compact, has-countable-dispersion-set, punctiform]
status: lean
lean: TopologyByExample.DispersionNetwork.small
---
## Statement

Let $X$ be [normal](../properties/normal.md) and
[$\sigma$-compact](../properties/sigma-compact.md). Suppose there is a
set $D\subseteq X$ of cardinality less than the continuum meeting every
compact connected set with at least two points. Then $X$ has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

By the [partition criterion](partitions-imply-covering-dimension.md),
it suffices to take any two pairs $(A_0,B_0)$ and $(A_1,B_1)$ of
disjoint closed sets and find disjoint partitions between the pairs.
Choose a continuous $f:X\to[0,1]$ taking the values $0,1$ on $A_0,B_0$
respectively. Choose $t\in(0,1)\setminus f[D]$. The level
$L=f^{-1}(t)$ is a partition between $A_0$ and $B_0$.

The closed subspace $L$ is normal and $\sigma$-compact. Since $L$ misses
$D$, it is [punctiform](../properties/punctiform.md). In particular it
is $T_1$, since a point together with a point of its closure forms a
compact connected set. It is therefore regular and
[zero-dimensional](sigma-compact-regular-t1-punctiform-implies-zero-dimensional.md).
Being Lindelöf as well, $L$ has a clopen subset $C$ containing
$L\cap A_1$ and disjoint from $L\cap B_1$. Indeed, take a countable clopen
cover refining the two complements in $L$ and disjointify it by removing
the earlier members. Take the union of the resulting pieces meeting $A_1$.

The sets $A_1\cup C$ and $B_1\cup(L\setminus C)$ are disjoint and closed
in $X$. Give them disjoint open neighbourhoods. The complement of the union
of those neighbourhoods is a partition between $A_1$ and $B_1$ missing $L$,
as required. $\blacksquare$
