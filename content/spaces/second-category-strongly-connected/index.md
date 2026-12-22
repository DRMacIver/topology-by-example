---
name: Sequences joined by strongly connected spaces
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SecondCategoryStronglyConnected.Space
  module: TopologyByExample.Spaces.SecondCategoryStronglyConnected
forms:
  subject: the space of sequences joined by strongly connected spaces
---
## Definition

Let $U\subseteq\mathbb N^{\mathbb N}$ be the set of all sequences $x=(x_0,x_1,\dots)$ of natural numbers with $x_0=0$ or with $x_i$ eventually constant, with the subspace topology of the product topology.

Let $Z$ be the space of [corkscrew sequences](../corkscrew-sequences/index.md), and fix two different points $z_0,z_1\in Z$. They exist, since the nonempty space $Z$ [is Hausdorff](../corkscrew-sequences/t2.md) and [not a Baire space](../corkscrew-sequences/baire.md).

Let $\mathcal P$ be the countable set of all pairs $p=(\sigma_0,\sigma_1)$ of finite sequences of natural numbers. Fix an injective map $c:\mathcal P\times\{0,1\}\to\mathbb N$. For $p\in\mathcal P$, $e\in\{0,1\}$ and $n\in\mathbb N$ let
$$
u^{p,e}_n=\sigma_e\frown(n,c(p,e),c(p,e),c(p,e),\dots)\in U .
$$

The space $X$ is the disjoint union of $U$ and of copies $Z^p$ of $Z$ for $p\in\mathcal P$. Write $z^p_e\in Z^p$ for the copy of $z_e$. A set $W\subseteq X$ is open if

- $W\cap U$ is open in $U$, and $W\cap Z^p$ is open in $Z^p$ for each $p$, and
- if $z^p_e\in W$, then $u^{p,e}_n\in W$ for almost all $n$.

So $U$ is an open subspace of $X$, and $u^{p,e}_n\to z^p_e$ as $n\to\infty$.

## Description

[Every continuous real-valued function on the space is constant](strongly-connected.md), and the space is [Urysohn](urysohn.md). The sequences in $U$ that start with $0$ form an open copy of $\mathbb N^{\mathbb N}$, so the space is [of second category](second-category.md). The sequences in $U$ that start with $1$ form a countable open set without isolated points, so it is [not a Baire space](baire.md).
