---
name: Pairs in the absolute of Cantor space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AbsolutePairs.Space
  module: TopologyByExample.Spaces.AbsolutePairs
forms:
  subject: the space of pairs in the absolute of Cantor space
---
## Definition

Let $K=\{0,1\}^{\mathbb N}$ be [Cantor space](../cantor-set/index.md),
let $C$ be its [Iliadis absolute](../../operators/iliadis-absolute.md)
and let $q:C\to K$ be the first-coordinate projection.

Choose a dense sequence in $K$ and repeat each term infinitely often
to give a sequence $(d_n)$. For $b\in\{0,1\}$ form the sequence
$$
y_{n,b}=(d_n(0),\ldots,d_n(n-1),b,1,0,0,\ldots).
$$
The initial segment from $d_n$ has length $n$, possibly zero.
All the $y_{n,b}$ are distinct, since the last $1$ has index $n+1$
and the preceding bit is $b$. Choose $z_{n,b}\in C$ with
$q(z_{n,b})=y_{n,b}$.

Take as points of $X$ all singletons $\{z\}$ with $z\in C$ together
with the pairs $P_n=\{z_{n,0},z_{n,1}\}$ for $n\in\mathbb N$.
For open $W\subseteq C$ put
$$
[W]=\{p\in X:p\subseteq W\}.
$$
These sets form a basis since $[C]=X$ and $[W]\cap[V]=[W\cap V]$.

## Description

Every nonempty open set contains
[infinitely many pairs](results/many-pairs.md), whereas a compact
set contains [only finitely many](results/bounded-pairs.md).
The singleton points form a dense compact copy of $C$. This gives
both the [Baire property](baire.md) and, by adding finite initial
segments of the pairs, [hemicompactness](hemicompact.md).
The cylinders of $K$ give a [countable $\pi$-base](countable-pi-weight.md).
