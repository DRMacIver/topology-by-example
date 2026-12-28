---
name: Interval levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IntervalLevels.Space
  module: TopologyByExample.Spaces.IntervalLevels
forms:
  subject: the space of interval levels
---
## Definition

Let $I=[0,1]$ have its usual topology. On $I\times\mathbb N$ a
neighbourhood of $(t,n)$ must contain a set of the form
$$
\{(t,n)\}\cup\bigl(V\times\{m:m\geq k\}\bigr),
$$
where $V$ is an open neighbourhood of $t$ in $I$ and $k\in\mathbb N$.
These sets form a neighbourhood base. For intersections take the
intersection of the horizontal neighbourhoods and the larger
height bound.

## Description

The levels form a [countable cover by closed discrete sets](sigma-closed-discrete.md).
Nevertheless the space is [connected](connected.md) and
[selectively sequentially pseudocompact](selectively-sequentially-pseudocompact.md).
Projection to the interval shows that it is
[not strongly connected](strongly-connected.md).
