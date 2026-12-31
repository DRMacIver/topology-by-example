---
name: Fans with outer pairs off a common sequence
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SharedSequence.Space ℝ false
  module: TopologyByExample.Spaces.SharedSequenceStars
forms:
  subject: the fans with outer pairs off a common sequence
---
## Definition

Let $I=\mathbb R$. Take isolated points $d_n$ for
$n\in\mathbb N$ and $x_i,y_i$ for $i\in I$. Add two-point sets
$J_n$ for $n\in\mathbb N$ and $P_i,Q_i$ for $i\in I$, all points
distinct. Give the points of $J_n$ the least neighbourhood
$J_n\cup\{d_n,d_{n+1}\}$. Write $D_k=\{d_n:n\ge k\}$.

At either point of the inner pair $P_i$ use the neighbourhood base
$$
P_i\cup\{y_i\}\cup D_k,\qquad k\in\mathbb N.
$$
At either point of the outer pair $Q_i$ use the least neighbourhood
$Q_i\cup\{x_i,y_i\}$.
These sets and the isolated singletons form a basis. Each family at
a pair is nested, and all points in its members outside that pair
are isolated.

## Description

The outer pairs have neighbourhoods disjoint from the common
sequence. A countable family of basic neighbourhoods sees only
countably many of these pairs even after taking its star in the
basis cover. Thus the space is [not star-Lindelöf](star-lindelof.md),
although its [density is at most the continuum](density-at-most-c.md).

The space has a [basis of compact open sets](compact-open-basis.md)
and a [σ-locally finite $k$-network](sigma-locally-finite-k-network.md).
It has [no closed point](has-closed-point.md), and every continuous
real-valued function is [constant](strongly-connected.md).
