---
name: 'Cocountable tails of rows'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CocountableRows.Space
  module: TopologyByExample.Spaces.CocountableRows
forms:
  subject: 'the space of cocountable tails of rows'
---
## Definition

Let $X=\mathbb N\times\mathbb R$ and write $R_i=\{i\}\times\mathbb R$.
Declare the empty set open. A nonempty set $U$ is open if, for some $n$ and
some countable $E\subseteq\mathbb R$, it contains
$$
\bigcup_{i\ge n}\{i\}\times(\mathbb R\setminus E).
$$
Equivalently, $U$ can omit finitely many rows and countably many further
points. Indeed, one may project the additional omitted points to their labels
in $\mathbb R$, and conversely $\mathbb N\times E$ is countable.

The condition passes to supersets. For intersections take the larger of two
bounds $n$ and the union of the two exceptional sets. Thus the open sets form
a topology.

## Description

The space is [hyperconnected](hyperconnected.md) and
[nodec](nodec.md). Although [countable sets are closed](countable-sets-closed.md),
the unions of even and odd rows give two disjoint dense $G_\delta$ sets, so
the space is [not weakly Volterra](weakly-volterra.md). A single row is a
[closed discrete set of cardinality $\mathfrak c$](closed-discrete-continuum.md).
