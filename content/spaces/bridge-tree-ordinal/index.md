---
name: Ultrafilter bridge tree over the countable ordinals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BridgeProfiles.OrdinalSeed
  module: TopologyByExample.Spaces.BiconnectedBridgeProfiles
forms:
  subject: the ultrafilter bridge tree over the countable ordinals
---
## Definition

Take the [space of countable ordinals](../omega-one/index.md) as $S$ in the [ultrafilter bridge tree construction](../bridge-tree-point/index.md). Attach one bridge at each starting point and subsequently at each new vertex, with the same marked points $a_n$ in every attachment.
