---
name: Dense levels in the Stone–Čech remainder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RemainderLevels.Space
  module: TopologyByExample.Spaces.RemainderLevels
forms:
  subject: the dense-level refinement of the Stone–Čech remainder
---
## Definition

Let $Y$ be the [Stone–Čech remainder](../stone-cech-remainder/index.md)
$\mathbb N^*$. Fix a [partition](results/dense-partition.md) of $Y$
into dense sets $D_n$, $n\in\mathbb N$, with $|D_0|>\mathfrak c$.
Write $T_n=\bigcup_{k>n}D_k$.

On the same underlying set give each $x\in D_n$ the basic
neighbourhoods
$$
\{x\}\cup(U\cap T_n)
$$
where $U$ ranges over the original open neighbourhoods of $x$.
These form a base. At $x$ intersect the original neighbourhoods,
and at $y\in U\cap T_n$ use the same $U$ and the higher level
of $y$. Every original open set remains open.

## Description

The closure of a basic neighbourhood still
[contains the original neighbourhood](results/closure.md).
Consequently the refinement is [H-closed](h-closed.md).
It is also an [almost P-space](almost-p-space.md).
But the tails form a decreasing sequence of dense open sets with
empty intersection, so the space is [not Baire](baire.md).
The [first level](closed-discrete-continuum.md) is closed and discrete
and has cardinality exceeding the [density](density-at-most-c.md).
