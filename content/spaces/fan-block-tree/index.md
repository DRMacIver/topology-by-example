---
name: Tree of hyperconnected blocks with convergent fans
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FanTree.Space
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
forms:
  subject: the tree of hyperconnected blocks with convergent fans
---
## Definition

Start with the [uniquely homogeneous tree of hyperconnected blocks](../homogeneous-block-tree/index.md)
on the free group $G$ with generators $a_i$, $i\in\mathbb N$.
Write $p_i=a_i^{-1}$ and $q_i=a_i^{-2}$. Index the generators by
pairs of natural numbers, writing $\langle n,k\rangle$ for the
index of the pair $(n,k)$.

Declare $U\subseteq G$ open if it is open in the original tree and
for each $g\in U$ and $n\in\mathbb N$ it contains
$gq_{\langle n,k\rangle}$ for all sufficiently large $k$.
These conditions are preserved by arbitrary unions and finite
intersections.

## Description

The [countably infinite](countably-infinite.md) [$T_1$](t1.md)
space is [uniquely homogeneous](uniquely-homogeneous.md).
The [convergent rows](results/rows.md) witness
[failure of $\alpha_4$](alpha-4.md). The space is
[not locally connected](locally-connected.md).
