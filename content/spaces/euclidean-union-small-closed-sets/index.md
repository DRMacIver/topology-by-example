---
name: Union of Euclidean spaces with small closed sets
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HyperconnectedEuclideanUnion.Space
  module: TopologyByExample.Spaces.HyperconnectedEuclideanUnion
forms:
  subject: the union of Euclidean spaces with small closed sets
---
## Definition

Let $X$ be the set of all sequences $x=(x_i)_{i\in\mathbb N}$ of real numbers with $x_i=0$ for almost all $i$. For $n\in\mathbb N$ let $R_n$ be the set of all $x\in X$ with $x_i=0$ for all $i\ge n$, and identify it with the Euclidean space $\mathbb R^n$. Then $R_0\subseteq R_1\subseteq\cdots$, and $X$ is the union of these sets.

The closed subsets of $X$ are $X$ itself and the sets $C$ for which there is an $n$ such that $C$ is a closed subset of the Euclidean space $R_n$. As $R_m$ is a closed subset of $R_n$ for $m\le n$, a closed subset of $R_n$ is also closed in $R_k$ for all $k\ge n$, and its intersection with each $R_k$ is closed in $R_k$. So finite unions and arbitrary intersections of closed sets are closed.

## Description

The space is [hyperconnected](hyperconnected.md), and it is the union of the nowhere dense closed sets $R_n$, so it is [not a Baire space](baire.md). It is [locally arc connected](locally-arc-connected.md), since two points of an open set are joined by a parabola that avoids its complement.
