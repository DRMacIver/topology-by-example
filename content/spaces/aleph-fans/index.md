---
name: Fans of increasing cardinality
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AlephFans.Space
  module: TopologyByExample.Spaces.AlephFanOrder
forms:
  subject: the space of fans of increasing cardinality
---
## Definition

For each $n\in\mathbb N$ take a root $r_n$ and disjoint levels
$L_{n,k}$ for $k\in\mathbb N$, each of cardinality $\aleph_n$.
Use distinct points throughout. The points of all the levels are
isolated. Give $r_n$ the basic neighbourhoods
$$
U_{n,m}=\{r_n\}\cup\bigcup_{k\ge m} L_{n,k}
\qquad(m\in\mathbb N).
$$
Thus $U_{n,0}$ is the entire $n$th fan and the fans form a
topological sum.

## Description

The roots' [homeomorphism orbits](finitely-many-orbits.md) are distinct
because their basic neighbourhoods have different cardinalities.
The space is [submaximal](submaximal.md) and has a
[regular $G_\delta$-diagonal](regular-gdelta-diagonal.md).
