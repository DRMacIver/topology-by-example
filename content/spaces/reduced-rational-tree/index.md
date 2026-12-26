---
name: Tree of rational choices
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ReducedRationalTree
  module: TopologyByExample.Spaces.ReducedRationalTree
forms:
  subject: the tree of rational choices
---
## Definition

A vertex $x=(n,a)$ of the **tree of rational choices** consists of a
level $n\in\mathbb Z$ and a sequence $a\colon\mathbb Z\to\mathbb Q$ with
finite support, zero above $n$. Call $a_i$ the label at level $i$.
The descendants of $x$ have level at least $n$ and agree with $a$ through
level $n$. We count $x$ among its own descendants.

For each open neighbourhood $U$ of $a_n$ in the
[rationals](../rationals/index.md), put
$$
S(n,a,U)=\{(m,b):m\ge n,\ b_i=a_i\text{ for }i<n,\ b_n\in U\}.
$$
These **sectors** form a neighbourhood base at $x$. Intersecting two
sectors at $x$ amounts to intersecting the two open sets of labels.
At a point of $S(n,a,U)$ of higher level, even
the sector allowing every last label stays in $S(n,a,U)$.

## Description

The tree is [countable](countable.md), [$T_0$](t0.md) and
[homogeneous](homogeneous.md). Common ancestors give a
[contraction](contractible.md) to the zero vertex of level zero.
A single rational label obstructs
[local connectedness](locally-connected.md). Translation of levels gives
a [homeomorphism without a fixed point](homeomorphism-fixed-point-property.md).
