---
name: Line extension of the coded cylinder space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
lean:
  type: TopologyByExample.LineCodedCylinderBase
  module: TopologyByExample.Spaces.LineExtension
forms:
  subject: the line extension of the coded cylinder space
---
## Definition

Let $S$ be the [coded cylinder space](../coded-cylinder-space/index.md), a countable T₁ space. Apply to $S$ the
construction of the [line extension of the compact coded cylinder space](../compact-coded-cylinder-line-extension/index.md),
which works for every countable T₁ space.

Thus $X$ is the disjoint union of $Y_0=\mathbb N$ and the iterated power sets $Y_{n+1}=\mathcal P(Y_n)$, the set $S$ is
identified with a subset of $Y_0$, and $J=X\setminus S$. There is a family of countable subsets of $X$, called lines,
such that

1. distinct lines have finite intersection,
2. every line has finitely many points in each $Y_n$, and
3. for every $R\subseteq X$ with $|R|=|X|$ and every $a\in X$ there are lines $L$ and $M$ with $L\cap M=\{a\}$ such that
   $L\cap R$ and $M\cap R$ are infinite.

A proper subset $C$ of $X$ is closed if $C\cap S$ is closed in $S$, every line that meets $C$ in an infinite set is
contained in $C$, and every infinite subset of $C\cap J$ meets some line in an infinite set. Such sets are called thin.

The arguments given for the compact version show that thin sets are countable, that $S$ is a closed subspace, that every
subset of $J$ is compact, and that a set $K\subseteq X$ is compact if and only if $K\cap S$ is compact.

## Description

The space is [T₁](t1.md), [hyperconnected](hyperconnected.md), [sequential](sequential.md),
[σ-compact](sigma-compact.md) and [strongly Choquet](strongly-choquet.md), and
[all its retracts are closed](closed-retracts.md). It is [core-compact](core-compact.md) but neither
[compact](compact.md) nor [locally compact](locally-compact.md). It is also [not coherent](coherent.md). Some nonempty
open sets are contained in compact sets, so it is [not nowhere locally compact](nowhere-locally-compact.md).
It is [$k$-Lindelöf](k-lindelof.md) but [not $k$-Menger](k-menger.md).
