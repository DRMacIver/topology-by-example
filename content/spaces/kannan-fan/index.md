---
name: Kannan–Rajagopalan–Hart space with an extra fan limit
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.KannanFan.Space
  module: TopologyByExample.Theorems.AlgebraicTopology.Bundle02
forms:
  subject: the Kannan–Rajagopalan–Hart space with an extra fan limit
---
## Definition

Let $K$ be the [Kannan–Rajagopalan–Hart space](../kannan-rajagopalan-hart/index.md).
For $n,k\in\mathbb N$ let $r_{nk}$ be the root of the tree with index
$$
i(n,k)=
\begin{cases}
k^2+n & n<k,\\
n^2+n+k & k\leq n.
\end{cases}
$$
This numbers the nonnegative trees bijectively, with $i(n,k)\geq k$.

Adjoin one point $p$. A set $U$ is open if $U\cap K$ is open in $K$
and, whenever $p\in U$, for each $n$ all but finitely many $r_{nk}$
belong to $U$.

## Description

Each sequence $k\mapsto r_{nk}$ [converges to both](t2.md) $p$ and
$+\infty$. At the new point one can omit an arbitrary diagonal of
these sequences, so the space [fails $\alpha_4$](alpha-4.md).
It still has [countably many continuous self-maps](countable-endomorphisms.md).
