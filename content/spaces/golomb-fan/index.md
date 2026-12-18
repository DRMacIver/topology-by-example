---
name: Golomb fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GolombFan.Space
  module: TopologyByExample.Spaces.GolombFan
forms:
  subject: the Golomb fan
---
## Definition

Let $G$ be the [Golomb space](../golomb-space/index.md). Fix a locally
finite sequence of pairwise disjoint nonempty regular open sets $W_n$
in $G$. To obtain such a sequence, enumerate $G$ as $(x_n)_{n\in\mathbb N}$
and start with $R_0=G$. At step $n$, choose a nonempty open set $D$
inside $R_n$ with $x_n\notin\overline D$. This is possible because
$G$ [has no isolated points](../golomb-space/has-isolated-point.md)
and is [Hausdorff](../golomb-space/t2.md). Choose $y\in D$ and similarly
take a nonempty open $R_{n+1}\subseteq D$ with
$y\notin\overline{R_{n+1}}$. By
[semiregularity](../golomb-space/semiregular.md), take $W_n$ regular
open with
$$y\in W_n\subseteq R_n\setminus\overline{R_{n+1}}.$$
All later sets lie in $R_{n+1}$, so they miss both $W_n$ and a
neighbourhood of $x_n$.

Index the squares $W_n\times W_n$ by pairs $(i,j)\in\mathbb N^2$
using a bijection, and denote them by $C_{ij}$. Adjoin one point $p$
to $G\times G$. A set $U$ is open if its trace on $G\times G$ is open
in the product topology and, whenever $p\in U$, for each $i$ we have
$C_{ij}\subseteq U$ for all sufficiently large $j$. These conditions
are preserved by arbitrary unions and finite intersections. In
particular a neighbourhood basis at $p$ consists of
$$B_f=\{p\}\cup\bigcup_{i\in\mathbb N}\bigcup_{j\ge f(i)} C_{ij},
\qquad f:\mathbb N\to\mathbb N.$$

## Description

The Golomb plane is a dense [connected](connected.md) open subspace.
The new point makes the fan [fail first countability](first-countable.md),
although it remains [Fréchet–Urysohn](frechet-urysohn.md). The use of
squares ensures that every $B_f$ is [regular open](semiregular.md).
