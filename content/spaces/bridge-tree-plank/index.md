---
name: Ultrafilter bridge tree over the Tychonoff plank
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BridgeProfiles.Plank
  module: TopologyByExample.Spaces.BiconnectedBridgeProfiles
forms:
  subject: the ultrafilter bridge tree over the Tychonoff plank
---
## Definition

Take the [Tychonoff plank](../tychonoff-plank/index.md) as $S$ in the [ultrafilter bridge tree construction](../bridge-tree-point/index.md). Attach one bridge at each starting point and subsequently at each new vertex, with the same marked points $a_n$ in every attachment.
