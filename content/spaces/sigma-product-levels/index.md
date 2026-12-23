---
name: Σ-products with levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SigmaLevels.Space
  module: TopologyByExample.Spaces.SigmaLevels
forms:
  subject: the space of Σ-products with levels
---
## Definition

Let $Q=[0,1]^{\mathbb R}$ with the product topology, and put $c_0=0$ and $c_{n+1}=\frac1{n+1}$ for $n\in\mathbb N$. Let $L_n$ be the set of all $x\in Q$ for which $x_r=c_n$ for all but countably many $r\in\mathbb R$. The numbers $c_n$ are pairwise different, so the sets $L_n$ are pairwise disjoint. Let
$$
X=\bigcup_{n\in\mathbb N}L_n,
$$
and let the *level* $\ell(x)$ of $x\in X$ be the $n$ with $x\in L_n$.

A set $U\subseteq X$ is open if for each $x\in U$ there is an open set $V\ni x$ in $Q$ such that $U$ contains all $y\in X\cap V$ with $\ell(y)\ge\ell(x)$. For $V\subseteq Q$ open and $n\in\mathbb N$ put
$$
V_n=\{y\in X\cap V:\ell(y)\ge n\}.
$$
These sets are open in $X$, and the sets $V_{\ell(x)}$ with $x\in V$ form a neighbourhood base at $x$. The topology is finer than the subspace topology of $X\subseteq Q$. On each $L_n$ the two topologies agree.

- (D) *If $V\subseteq Q$ is open and not empty, then $V\cap L_n\ne\emptyset$ for each $n$.* Indeed, let $x\in V$. There is a finite set $F\subseteq\mathbb R$ such that $V$ contains all $y\in Q$ that agree with $x$ on $F$. The point that agrees with $x$ on $F$ and has all other coordinates equal to $c_n$ belongs to $V\cap L_n$.

## Description

The space is [Hausdorff](t2.md), [sequentially compact](sequentially-compact.md), [connected](connected.md) and [locally connected](locally-connected.md), and it satisfies the [countable chain condition](countable-chain-condition.md). For each $n$ the points of level at least $n$ form a dense open set. The intersection of these sets is empty, so the space is [not a Baire space](baire.md). Since [sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md) and [countably compact regular spaces are Baire spaces](../../theorems/countably-compact-regular-implies-baire.md), it is not [regular](../../properties/regular.md).
