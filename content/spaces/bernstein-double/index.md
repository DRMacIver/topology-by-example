---
name: The Bernstein double of the compactified line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.BernsteinDouble.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.BernsteinDouble.nontrivial}
lean:
  type: TopologyByExample.BernsteinDouble.Space
  module: TopologyByExample.Spaces.BernsteinDouble
forms:
  subject: the Bernstein double of the compactified line
---
## Definition

Let $K$ be the [one-point compactification](../../operators/one-point-compactification.md)
of $\mathbb R$, and take a [Bernstein set](../bernstein-set/index.md)
$B\subseteq\mathbb R$. Over each $t\in B$ take two points $t_0,t_1$.
Over each $t\in K\setminus B$ take a single point $t_*$. Write $p$ for
the projection onto $K$.

As $U$ runs through the open neighbourhoods of $t$ in $K$, take the
following basic neighbourhoods.

* At $t_i$ for $i=0,1$, take $\{s_i:s\in U\cap B\}$.
* At $t_*$ take $p^{-1}(U)$.

Thus the space is a subspace of $K\times\{0,1,*\}$, where $0$ and $1$
are isolated and the only neighbourhood of $*$ is the whole label set.

## Description

The space is [second countable](second-countable.md) and
[H-closed](h-closed.md), and all its
[compact subsets are countable](compact-sets-countable.md).
The pairs $(t_0,t_1)$ witness the failure of a
[small diagonal](small-diagonal.md).
