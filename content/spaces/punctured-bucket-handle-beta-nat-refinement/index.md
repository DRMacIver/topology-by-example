---
name: 'Refinement of the compactified punctured bucket-handle around a copy of $\beta\mathbb N$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BucketHandle.BetaCopyRefinement
  module: TopologyByExample.Spaces.BucketHandleRefinements
forms:
  subject: the refinement of the compactified punctured bucket-handle around a copy of $\beta\mathbb N$
---
## Definition

Let $B$ be the [bucket-handle continuum](../bucket-handle/index.md), let $o\in B$ be the point all of whose coordinates are $0$, and let $P=B\setminus\{o\}$. Let $\beta P$ be the Stone–Čech compactification of $P$. We regard $P$ as a subspace of $\beta P$.

Choose different points $x_0,x_1,\dots$ of $P$ that converge to $o$ in $B$. The continuous extension $e\colon\beta\mathbb N\to\beta P$ of the map $n\mapsto x_n$ is [injective](../bucket-handle/results/punctured-compactification.md). So its image $H$ is a closed subspace of $\beta P$ that is homeomorphic to the [Stone–Čech compactification of $\mathbb N$](../stone-cech-naturals/index.md).

Let $D$ be a countable dense subset of $\beta P$. The subsets of $\beta P\setminus D$ form a codense ideal. It is [contained in a maximal codense ideal](../../theorems/maximal-codense-ideals.md) $\mathcal M$. For $x\in H$ let $\mathcal J_x=\{E\in\mathcal M:E\cap H=\emptyset\}$, and for $x\notin H$ let $\mathcal J_x=\mathcal M$. The set $H$ is nowhere dense, as we show below, and so it is a member of $\mathcal M$. The space $Y$ is the [refinement](../../glossary/maximal-codense-ideal.md) of $\beta P$ by the ideals $\mathcal J_x$, with the exceptional set $H$. So a set $W\subseteq\beta P$ is open in $Y$ if for every $x\in W$ there are an open subset $U$ of $\beta P$ with $x\in U$ and a set $E\in\mathcal J_x$ such that $U\setminus E\subseteq W$.

*We have $H\cap P=\{x_n:n\in\mathbb N\}$, and $H$ is nowhere dense in $\beta P$.* Let $\pi\colon\beta P\to B$ be the continuous extension of the inclusion of $P$. The set $\{o\}\cup\{x_n:n\in\mathbb N\}$ is closed in $B$ and contains $\pi(x_n)=x_n$ for all $n$. So it contains $\pi(H)$, and this proves the first statement. The space $P$ is dense in $\beta P$, and nonempty open subsets of $P$ are open in $B$ and hence [uncountable](../bucket-handle/results/connected-subsets.md). If the closed set $H$ contains a nonempty open subset $V$ of $\beta P$, then $V\cap P$ is a nonempty open subset of $P$ that is contained in the countable set $H\cap P$, which is impossible.

## Description

We use the following facts.

1. *The subspace $H$ of $Y$ is closed and homeomorphic to $\beta\mathbb N$.* The topology of $Y$ is finer than that of $\beta P$, so $H$ is closed in $Y$. A neighbourhood of $x\in H$ in $Y$ contains a set $U\setminus E$ with $U$ open in $\beta P$, $x\in U$ and $E\cap H=\emptyset$. So it contains $U\cap H$. Hence $Y$ and $\beta P$ induce the same topology on $H$.
2. *If $E\in\mathcal M$ and $E\cap H=\emptyset$, then $E$ and all its subsets are closed and discrete in $Y$.* We have $E\in\mathcal J_x$ for all $x$, and the [basic properties](../../glossary/maximal-codense-ideal.md) of refinements apply.
3. *There are different points $q_0,q_1,\dots$ of $\beta P\setminus(D\cup H)$ such that $\{q_k:k\ge n\}$ is dense in $\beta P$ for every $n$.* The set $(D\cap P)\cup\{x_n:n\in\mathbb N\}$ is countable, so there are [different points of $P$ outside this set](../bucket-handle/results/punctured-connected-subsets.md) for which all sets $\{q_k:k\ge n\}$ are dense in $P$. The space $P$ is dense in $\beta P$, and $H\cap P=\{x_n:n\in\mathbb N\}$.
4. *With $D=\{d_0,d_1,\dots\}$, the sets $E_n=(\beta P\setminus D)\cup\{d_0,\dots,d_n\}$ are members of $\mathcal M$, and their union is $\beta P$.* The space $\beta P$ is a connected T₁ space with more than one point. So it has no isolated points, and finite sets are nowhere dense.

The space is [biconnected](biconnected.md) and has [no dispersion point](has-dispersion-point.md), but it has a [countable dispersion set](has-countable-dispersion-set.md). It is [pseudocompact](pseudocompact.md), [functionally Hausdorff](functionally-hausdorff.md), [separable](separable.md) and [sequentially discrete](sequentially-discrete.md). Since it contains a copy of $\beta\mathbb N$, it is neither [anticompact](anticompact.md) nor [countably tight](countable-tightness.md). It is [countably metacompact](countably-metacompact.md) but not [countably paracompact](countably-paracompact.md).
