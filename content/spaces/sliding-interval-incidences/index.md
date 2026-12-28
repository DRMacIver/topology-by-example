---
name: Incidences of sliding intervals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GrowingIntervals.Space false
  module: TopologyByExample.Spaces.GrowingIntervals
forms:
  subject: the incidence space of sliding intervals
---
## Definition

Take vertices $v_i$ and isolated points $p_j$ for $i,j\in\mathbb N$.
The smallest open neighbourhood of $v_i$ is
$$
S_i=\{v_i\}\cup\{p_j:i\le j\le 2i+1\}.
$$
Thus a set is open precisely when it contains $S_i$ for every
$v_i$ it contains. This condition is preserved by arbitrary
unions and intersections.

## Description

The sets $S_i$ have [unbounded finite sizes](finitely-many-orbits.md)
and together with the isolated singletons form a
[locally finite base](locally-finite-base.md).
The space is [connected](connected.md) and
[submaximal](submaximal.md).
