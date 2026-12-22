---
name: Declaring two disjoint dense sets of a metrizable space open gives a metacompact space
kind: general
status: lean
lean: TopologyByExample.TwinDense.instMetacompactSpaceSpaceOfMetrizableSpace
---
## Statement

Let $D_0$ and $D_1$ be disjoint dense subsets of a space $X$ such that
$R=X\setminus(D_0\cup D_1)$ is also dense. Let $X^*$ be the set $X$ with
the coarsest topology that contains the topology of $X$ and in which $D_0$
and $D_1$ are open. If $X$ is [metrizable](../properties/metrizable.md), then $X^*$ is
[metacompact](../properties/metacompact.md).

## Proof

Let $\mathcal U$ be an open cover of $X^*$. Let $W$ be the union of all open sets of $X$
contained in some member of $\mathcal U$. Points of $R$ have the same neighbourhoods in $X$
and $X^*$, so $R\subseteq W$.

The subspaces $W$, $D_0$ and $D_1$ of $X$ are metrizable, hence
[paracompact](metrizable-implies-paracompact.md) and so
[metacompact](paracompact-implies-metacompact.md). Every open subset of $W$ is open in $X$, and
so in $X^*$. If $O$ is open in $X$ then $O\cap D_i$ is open in $X^*$, so every open
subset of the subspace $D_i$ of $X$ is open in $X^*$. A point of $D_i$ has a neighbourhood in
this subspace contained in a member of $\mathcal U$. Thus each of $W$, $D_0$ and $D_1$ has a
point-finite cover by open subsets of $X^*$, each contained in it and in a member of
$\mathcal U$. The union of these three families covers $W\cup D_0\cup D_1=X$ and is point
finite. $\blacksquare$
