---
name: Cofinite rows with finitely many exceptions
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmittedRows.Space
  module: TopologyByExample.Spaces.OmittedRows
forms:
  subject: the space of cofinite rows with finitely many exceptions
---
## Definition

Fix a set $I$ of cardinality $\aleph_1$. To the disjoint union
of rows $R_i=\{i\}\times\mathbb N$ for $i\in I$, adjoin a point $p$.
Each row is open with the cofinite topology. A neighbourhood base
at $p$ consists of the sets
$$
\{p\}\cup\bigl((I\setminus F)\times\{m:m\ge k\}\bigr),
$$
where $F\subseteq I$ is finite and $k\in\mathbb N$.
For intersections one takes the union of the exceptional sets
and the larger height bound.

## Description

The space has [cardinality $\aleph_1$](cardinality-aleph-one.md)
and is [σ-closed-discrete](sigma-closed-discrete.md).
The option to omit finitely many whole rows gives
[uncountably many clopen sets](countably-many-clopen-sets.md),
while the common height bound on the remaining rows makes the
space [compact-bounded](compact-bounded.md).
