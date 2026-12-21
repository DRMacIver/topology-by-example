---
name: Nonzero sign triples with distinct multiplicities
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.MarkedSheet.nonempty}
  - {condition: distinct-class-sizes, status: lean, lean: TopologyByExample.MarkedSheet.distinct}
  - {condition: sign-triple-type, status: lean, lean: TopologyByExample.MarkedSheet.equiv, lean_proof: "⟨TopologyByExample.MarkedSheet.equiv⟩"}
lean:
  type: TopologyByExample.MarkedSheet.Space
  module: TopologyByExample.Spaces.MarkedSheet
forms:
  subject: the space of nonzero sign triples with distinct multiplicities
---
## Definition

Number the [nonzero sign triples](../nonzero-sign-triples/index.md)
from $0$ to $25$ in any fixed order. Replace triple number $i$ by $i+2$
copies. Give the resulting set the topology induced by the projection
$q$ forgetting the copy index.

## Description

Two points have the same open neighbourhoods exactly when they are
copies of the same triple, by the [T₀ property](../nonzero-sign-triples/t0.md)
of the sign space. The sizes of these classes distinguish the triples
even under [homeomorphisms of certain products](../../theorems/product-distinct-class-sizes-compact-open.md).
The space remains [simply connected](simply-connected.md) and
[nonaspherical](aspherical.md).
