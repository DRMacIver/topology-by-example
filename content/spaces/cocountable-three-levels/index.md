---
name: Three levels with cocountable neighbourhoods
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CocountableThreeLevels.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.CocountableThreeLevels.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.CocountableThreeLevels.nontrivial}
lean:
  type: TopologyByExample.CocountableThreeLevels.Space
  module: TopologyByExample.Spaces.CocountableThreeLevels
forms:
  subject: the three levels with cocountable neighbourhoods
---
## Definition

Take three disjoint sets $L,M,H$, in that order from bottom to top.
Let $L$ and $H$ be copies of $\mathbb R$ and $M$ a copy of
$\mathcal P(\mathbb R)$. A set $U$ is open if, for each point of
$U$, all but countably many points of every lower level belong to
$U$. In particular, the bottom points are isolated.

## Description

The three levels play different roles. The bottom is a
[dense set of size continuum](density-at-most-c.md), while the top is
[closed discrete of the same size](closed-discrete-continuum.md).
The larger middle level supplies a common point of arbitrarily
prescribed neighbourhoods at the top, giving the
[strongly star-Lindelöf property](strongly-star-lindelof.md).
