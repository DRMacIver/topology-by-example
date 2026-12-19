---
name: Figure-eight with isolated points over the common vertex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FixedFreeGroup.Space
  module: TopologyByExample.Spaces.FixedFreeGroup
forms:
  subject: the figure-eight with isolated points over the common vertex
---
## Definition

Let $X$ be the [figure-eight](../figure-eight/index.md) and let $p$
be the common vertex of its two circles. Adjoin an isolated point
$t_r$ for each $r\in\mathbb{R}$. In the resulting space $Y$ a set
meeting $X$ is open if its trace on $X$ is open and it contains all
but countably many $t_r$, with all $t_r$ required if it contains $p$.

Equivalently, in the space of [cocountable copies](../../operators/cocountable-copies.md)
of $X$, keep the central copy and just $t_r=s_r(p)$ in each outer
copy. The conditions above hold for every open set of this subspace.
Conversely, to realise such a set as an open trace, take the specified
central trace and the whole outer copy for each included $t_r$. In
each remaining copy take the points corresponding to the central trace.

## Description

The enlarged figure-eight is [path connected](path-connected.md) and
has the [fixed-point property](fixed-point-property.md). Its
[fundamental group is free on two generators](results/fundamental-group.md),
so it is [torsion-free](torsion-free-fundamental-group.md) and
[nonabelian](abelian-fundamental-group.md).
