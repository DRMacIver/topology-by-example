---
name: Incidences of initial intervals with a common vertex
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GrowingIntervals.Space true
  module: TopologyByExample.Spaces.GrowingIntervals
forms:
  subject: the incidence space of initial intervals with a common vertex
---
## Definition

Take vertices $v_i$ and isolated points $p_j$ for $i,j\in\mathbb N$.
The smallest open neighbourhoods of the vertices are
$$
S_0=\{v_0\}\cup\{p_j:j\in\mathbb N\},\qquad
S_i=\{v_i\}\cup\{p_j:0\le j\le i+1\}\quad(i>0).
$$
A set is open precisely when it contains $S_i$ for every
$v_i$ it contains. This condition is preserved by arbitrary
unions and intersections.

## Description

Every [nonempty open set has $v_0$ in its closure](superconnected.md),
and for every open cover the
[star of $p_0$](strongly-star-compact.md) is the whole space.
The space is [submaximal](submaximal.md) and has
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
