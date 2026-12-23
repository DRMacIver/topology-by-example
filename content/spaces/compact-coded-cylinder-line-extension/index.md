---
name: Line extension of the compact coded cylinder space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
lean:
  type: TopologyByExample.LineCodedCylinder
  module: TopologyByExample.Spaces.LineExtension
forms:
  subject: the line extension of the compact coded cylinder space
---
## Definition

Let $S$ be the [cofinite-point extension of the coded cylinder space](../cofinite-point-coded-cylinder-space/index.md), a
countable T₁ space.

**Points.** Let $Y_0=\mathbb N$, let $Y_{n+1}$ be the power set of $Y_n$, and let $X$ be the disjoint union of the sets
$Y_n$, called the *levels* of $X$. The set $X$ is uncountable. Identify $S$ with a subset of $Y_0$ by a fixed injection,
and put $J=X\setminus S$.

**Lines.** As in the construction of the [rigid space of countable lines](../rigid-line-space/index.md), there is a
family $\mathcal L$ of countable subsets of $X$, called *lines*, such that

1. distinct lines have finite intersection,
2. every line has finitely many points in each level, and
3. for every $R\subseteq X$ with $|R|=|X|$ and every $a\in X$ there are lines $L$ and $M$ with $L\cap M=\{a\}$ such that
   $L\cap R$ and $M\cap R$ are infinite.

By (2) every line has finitely many points in $S$.

**Topology.** A set $C\subseteq X$ is closed if $C=X$, or if $C$ is *thin*, which means that the following hold.

- The set $C\cap S$ is closed in the given topology of $S$.
- Every line that meets $C$ in an infinite set is contained in $C$.
- Every infinite subset of $C\cap J$ meets some line in an infinite set.

The union of two thin sets is thin, and an intersection of closed sets, not all equal to $X$, is thin. So these are the
closed sets of a topology.

*Thin sets are countable.* If a thin set $C$ had infinitely many points of $J$ in some level, then a line would contain
infinitely many of them, contrary to (2). So $C\cap J$ has finitely many points in each level, and $S$ is countable.

*The set $S$ is a closed subspace.* The trace on $S$ of a closed set is closed in $S$. Conversely, let $C\subseteq S$ be
closed in $S$. Lines meet $C$ in finite sets and $C\cap J$ is empty, so $C$ is thin.

*Every subset of $J$ is compact.* It is enough to show that $J$ is [Noetherian](../../properties/noetherian.md).
Suppose that $D_0\cap J\supsetneq D_1\cap J\supsetneq\cdots$ with every $D_n$ closed in $X$. The sets $D_n$ with $n\ge1$
are not equal to $X$, so they are thin. Choose $x_n\in (D_n\cap J)\setminus D_{n+1}$ for $n\ge1$. These points are
distinct and lie in $D_1\cap J$, so some line $L$ contains infinitely many of them. For every $n\ge1$ the set $D_n$
contains $x_m$ for all $m\ge n$, so $L\cap D_n$ is infinite and $L\subseteq D_n$. Choose $k$ with $x_k\in L$. Then
$x_k\in D_{k+1}$, a contradiction.

Hence a set $K\subseteq X$ is compact if and only if $K\cap S$ is compact. If $K$ is compact, then so is its intersection
with the closed set $S$. If $K\cap S$ is compact, then $K$ is the union of this set and $K\cap J$.

## Description

The space is [compact](compact.md), [T₁](t1.md), [hyperconnected](hyperconnected.md), [sequential](sequential.md) and
[strongly Choquet](strongly-choquet.md), and [all its retracts are closed](closed-retracts.md). It is
[core-compact](core-compact.md) but [not locally compact](locally-compact.md). It is also [not coherent](coherent.md).
Every nonempty open set has a countable complement, which gives the [ω-Rothberger property](omega-rothberger.md).
