---
name: Fences indexed by binary sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CodedFences.Space
  module: TopologyByExample.Spaces.CodedFences
forms:
  subject: the space of fences indexed by binary sequences
---
## Definition

For each subset $A$ of $\mathbb N$, take a ray with vertices
$v_{A,n}$ for $n\in\mathbb N$ and an edge $e_{A,n}$ joining
$v_{A,n}$ to $v_{A,n+1}$. At each $v_{A,n}$ with $n\in A$ attach
a leaf $\ell_{A,n}$. All vertices, edges and leaves of these disjoint
rays are points of the space.

A set is open if it includes both endpoints of every edge it contains
and the vertex of every leaf it contains. Thus each point $p$ has a
least open neighbourhood $N(p)$, consisting of $p$ and its incident
vertices. Each vertex is isolated.

## Description

The least open neighbourhoods give a [locally finite base](locally-finite-base.md).
There are [uncountably many](countable.md) initial vertices, yet the
locations of the leaves distinguish every ray from every other one
and make the space [rigid](rigid.md).
