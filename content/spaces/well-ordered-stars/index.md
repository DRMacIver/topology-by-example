---
name: Stars with nested vertex sets over a well-order
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.WellOrderedStars.Large
  module: TopologyByExample.Spaces.WellOrderedStars
forms:
  subject: the space of stars with nested vertex sets over a well-order
---
## Definition

Fix a well-order on $I=\mathcal P(\mathcal P(\mathbb R))$.
Take two disjoint copies of $I$, with vertices $v_i$ in one copy
and centres $p_i$ in the other. Isolate the vertices and give $p_i$
the least open neighbourhood
$$
S_i=\{p_i\}\cup\{v_j:i\leq j\}.
$$
These sets together with the vertex singletons form a base, since
two distinct stars meet only in isolated vertices.

## Description

The sets of vertices in the stars determine the well-order,
making the space [rigid](rigid.md). Every dense set contains the
entire vertex layer, which makes the space [submaximal](submaximal.md).
There are [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md).
