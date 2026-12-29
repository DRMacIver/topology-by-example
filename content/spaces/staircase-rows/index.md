---
name: Staircase rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.StaircaseRows.Space
  module: TopologyByExample.Spaces.StaircaseRows
forms:
  subject: the space of staircase rows
---
## Definition

Take the grid $\mathbb R\times\mathbb N$. Write
$$
T(r,k)=\{(r,m):m\ge k\},\qquad D_r=T(r,0).
$$
Give $(r,k)$ the least neighbourhood $T(r,k)$. Add a two-point
set $P_r$ for each $r\in\mathbb R$ and a two-point set $Q_s$ for
each sequence $s\colon\mathbb N\to\mathbb R$, all disjoint from
one another and from the grid.

At either point of $P_r$ use the neighbourhood base
$$
P_r\cup D_r\cup T(0,k),\qquad k\in\mathbb N.
$$
At either point of $Q_s$ use the neighbourhood base
$$
Q_s\cup T(0,k)\cup\bigcup_{i\ge k}T(s(i),i),\qquad k\in\mathbb N.
$$
These sets decrease with $k$ and contain the least neighbourhood
of every grid point they contain. The two points of any pair
have the same basic neighbourhoods. Thus these sets and the row
tails form a basis.

## Description

The space is [first countable](first-countable.md) and
[locally countable](locally-countable.md), with a
[basis of compact open sets](compact-open-basis.md).
The tails along a sequence of rows start higher and higher,
so each horizontal level of the grid gives a locally finite family
of singletons. This gives a
[σ-locally finite network](sigma-locally-finite-network.md).
Yet a nonempty open subset of a row meets every tail of that row.
The pairs $Q_s$ therefore obstruct every
[σ-locally finite $\pi$-base](sigma-locally-finite-pi-base.md).

The common row $D_0$ gives [star-compactness](star-compact.md)
and forces every continuous real-valued function to be
[constant](strongly-connected.md).
