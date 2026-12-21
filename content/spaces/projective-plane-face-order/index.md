---
name: Face space of the six-vertex projective plane
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.FinitePoset.HomologyCert.Examples.projectivePlane_nonempty
lean:
  type: TopologyByExample.FinitePoset.HomologyCert.Examples.ProjectivePlane.code.Space
  module: TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart01
forms:
  subject: the face space of the six-vertex projective plane
---
## Definition

On the vertex set $\{0,1,2,3,4,5\}$ take the ten triangles
$$
012,\quad 013,\quad 024,\quad 134,\quad 234,\quad
125,\quad 035,\quad 235,\quad 045,\quad 145,
$$
where $ijk$ denotes $\{i,j,k\}$. The points of the space are the
nonempty subsets of these triangles, ordered by inclusion. The open
sets are the upper sets for this order. Unions and intersections of
upper sets are again upper sets.

## Description

This [31-point space](finite.md) is [rationally acyclic](rationally-acyclic.md),
but its [first integral homology group](trivial-first-homology.md)
contains an element of order two.
