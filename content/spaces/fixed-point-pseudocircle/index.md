---
name: Pseudocircle with isolated points over one vertex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FixedPointPseudocircle.Space
  module: TopologyByExample.Spaces.FixedPointPseudocircle
forms:
  subject: the pseudocircle with isolated points over one vertex
---
## Definition

In the space of [cocountable copies](../../operators/cocountable-copies.md)
of the [pseudocircle](../pseudocircle/index.md), keep the central copy
$C=\{a_0,a_1,b_0,b_1\}$ and only the point $t_r$ corresponding to $a_0$
in each outer copy $r\in\mathbb R$. Give this set the subspace topology.

Thus the $t_r$ are isolated. An open set meeting $C$ has open trace
on $C$ and contains all but countably many $t_r$. If it contains
$a_0$, it contains them all. These conditions suffice for openness.
Indeed, take whole outer copies at the indices included, and in each
omitted copy take just the points corresponding to the central trace.

## Description

Adding these points gives the [fixed-point property](fixed-point-property.md)
while preserving [singular homology](results/homology.md).
In particular the [Euler characteristic is zero](euler-characteristic-zero.md).
