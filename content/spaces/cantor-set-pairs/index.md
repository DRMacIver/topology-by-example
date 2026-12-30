---
name: Two-point subsets of the Cantor set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorPairs.Pairs
  module: TopologyByExample.Spaces.CantorPairsCategory
forms:
  subject: the space of two-point subsets of the Cantor set
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. The points of the space $X$ are the subsets of $C$ with exactly two elements. For $U\subseteq C$ put
$$
\Box U=\{s\in X:s\subseteq U\}.
$$
The sets $\Box U$ with $U\subseteq C$ open form a base for the topology of $X$. This is the topology that $X$ inherits from the [nonempty finite upper Vietoris hyperspace](../../operators/finite-upper.md) of $C$.

Every open set $W\subseteq X$ is a union of sets $\Box U$ with $U$ open and closed. Indeed, let $s\in W$ and let $V\subseteq C$ be open with $s\subseteq V$ and $\Box V\subseteq W$. Then $V$ contains open and closed neighbourhoods of the two elements of $s$, and we take $U$ to be their union.

The *cylinder of length $n$* of a point $x\in C$ is the set of all $y\in C$ with $y_i=x_i$ for $i<n$.

## Description

If the two members of a pair move towards the same point, the pair converges to every pair that contains this point. This makes the space [compact](compact.md), [locally compact](locally-compact.md) and [sequentially compact](sequentially-compact.md). It is [semiregular](semiregular.md), and [every path in it is constant](totally-path-disconnected.md). The pairs whose members agree in the first $n$ coordinates form a dense open set, and no pair belongs to all these sets, so the space is [not a Baire space](baire.md). In fact it is
[meagre in itself](second-category.md).
