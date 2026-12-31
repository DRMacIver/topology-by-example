---
name: A continuum of limits on a common discrete set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SharedCofiniteCore.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.SharedCofiniteCore.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SharedCofiniteCore.nontrivial}
lean:
  type: TopologyByExample.SharedCofiniteCore.Space
  module: TopologyByExample.Spaces.SharedCofiniteCore
forms:
  subject: the space with a continuum of limits on a common discrete set
---
## Definition

Take disjoint copies of $I=\mathcal P(\mathbb R)$ and $D=\mathbb R$.
Isolate the points of $I$. At each $d\in D$ use the neighbourhood base
$$
\{d\}\cup (I\setminus F),\qquad F\subseteq I\text{ finite}.
$$

## Description

The neighbourhoods of the different limits share so many isolated
points that one point can meet a prescribed neighbourhood at every
limit simultaneously. This gives [strong star compactness](strongly-star-compact.md)
even though the limits form a
[closed discrete set of size continuum](closed-discrete-continuum.md).
