---
name: Nonzero sign triples with one closed point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.PointedSheet.nonempty}
  - {condition: distinct-class-sizes, status: lean, lean: TopologyByExample.PointedSheet.distinct}
  - {condition: odd-class-sizes, status: lean, lean: TopologyByExample.PointedSheet.odd}
  - {condition: at-most-one-closed-point, status: lean, lean: TopologyByExample.PointedSheet.uniqueClosed}
  - {condition: sign-triple-type, status: lean, lean: TopologyByExample.PointedSheet.equiv, lean_proof: "⟨TopologyByExample.PointedSheet.equiv⟩"}
lean:
  type: TopologyByExample.PointedSheet.Space
  module: TopologyByExample.Spaces.PointedSheet
forms:
  subject: the space of nonzero sign triples with one closed point
---
## Definition

Number the [nonzero sign triples](../nonzero-sign-triples/index.md)
from $0$ to $25$ with $(+,0,0)$ first.
For each triple with number $i$ take $2i+1$ copies. Give the
resulting set the topology induced by the projection $q$ forgetting
the copy index.

## Description

The copies of each triple form one class of topologically indistinguishable
points, since the original space is [T₀](../nonzero-sign-triples/t0.md).
These classes have pairwise distinct odd sizes. The only
[closed point](has-closed-point.md) lies over $(+,0,0)$.
It is [not isolated](has-isolated-point.md).
