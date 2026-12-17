---
name: Ultrafilter bridge tree over the deleted Tychonoff corkscrew and Balogh’s space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh
  module: TopologyByExample.Spaces.BiconnectedBridgeProfiles
forms:
  subject: the ultrafilter bridge tree over the deleted Tychonoff corkscrew and Balogh’s space
---
## Definition

Take the disjoint sum of the [deleted Tychonoff corkscrew](../deleted-tychonoff-corkscrew/index.md) and [Balogh’s Dowker space](../balogh-dowker/index.md) as $S$ in the [ultrafilter bridge tree construction](../bridge-tree-point/index.md). Attach one bridge at each starting point and subsequently at each new vertex, with the same marked points $a_n$ in every attachment.
