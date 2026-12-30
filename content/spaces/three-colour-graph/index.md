---
name: Three-colour incidence graph with a common limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThreeColourGraph.Space
  module: TopologyByExample.Spaces.ThreeColourGraphProfile
forms:
  subject: the three-colour incidence graph with a common limit
---
## Definition

For each $k\in\mathbb N$ take a vertex $v_k$ of colour $k\bmod 3$
and two edges $e_k^1,e_k^4$, joining $v_k$ to $v_{k+1}$ and $v_{k+4}$
respectively. The points are the vertices, the edges and one extra
point $\omega$.

A set $U$ is open if it satisfies the following conditions.

* With each vertex it contains all incident edges.
* If nonempty, it contains all but finitely many edges.
* If it contains a vertex of colour $i$ or contains $\omega$, it
  contains all but finitely many vertices of colour $i$.

These conditions hold for the empty set and the whole space. They
pass to finite intersections because finite unions of finite sets are
finite. For an arbitrary union, any point triggering one of the
conditions already belongs to a member of the union.

## Description

The [specialisation order](results/specialisation.md) records incidence.
Every [proper closed set](results/closed-sets.md) consists of finitely
many points together with a union of whole colours, each taken with
the common limit $\omega$.
