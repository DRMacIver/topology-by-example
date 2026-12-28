---
name: Real edge stars with permanent isolated points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RealStars.Space true
  module: TopologyByExample.Spaces.RealStars
forms:
  subject: the space of real edge stars with permanent isolated points
---
## Definition

Use the points and labels of the
[real edge stars](../real-edge-stars/index.md). Keep all the same
isolated points. In every basic neighbourhood at $r_t$ include
also the private point $p_t$. Give $a_e$ and $b_e$ the smallest
neighbourhoods
$$
\{a_e\}\cup L_e\cup M_e,\qquad \{b_e\}\cup M_e\cup R_e,
$$
respectively. As before, neighbourhoods at the same centre are
nested and basic neighbourhoods at distinct centres meet only
in isolated points.

## Description

Each point now has an isolated point common to all its
neighbourhoods. This makes the space an
[almost P-space](almost-p-space.md).
It is [submaximal](submaximal.md) with a
[σ-discrete base](sigma-discrete-base.md).
The roots still admit
[separation by a continuous real-valued function but by no clopen set](strongly-zero-dimensional.md).
