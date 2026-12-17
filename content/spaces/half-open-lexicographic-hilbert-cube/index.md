---
name: Half-open lexicographic Hilbert cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HalfOpenLexCube.Space
  module: TopologyByExample.Spaces.HalfOpenLexCube
forms:
  subject: the half-open lexicographic Hilbert cube
---
## Definition

Delete the greatest element $(1,1,\ldots)$ from the
[lexicographically ordered Hilbert cube](../lexicographic-hilbert-cube/index.md)
and give the remaining initial interval the subspace topology.
