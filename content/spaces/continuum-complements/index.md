---
name: Complements of sets of size at most continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ContinuumComplements.Space
  module: TopologyByExample.Spaces.ContinuumComplements
forms:
  subject: the topology of complements of sets of size at most continuum
---
## Definition

Take $X=\mathcal P(\mathbb R)$. Its closed sets are $X$ itself and
all sets of cardinality at most $\mathfrak c$. These include the
empty set and are closed under arbitrary intersections and finite
unions.

## Description

This is a [$T_1$](t1.md) [P-space](p-space.md) with a
[small diagonal](small-diagonal.md). It is
[hyperconnected](hyperconnected.md), even though its
[density exceeds the continuum](density-at-most-c.md).
