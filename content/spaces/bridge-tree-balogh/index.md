---
name: Ultrafilter bridge tree over Balogh’s Dowker space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BridgeProfiles.BaloghOnly
  module: TopologyByExample.Spaces.BiconnectedBridgeProfiles
forms:
  subject: the ultrafilter bridge tree over Balogh’s Dowker space
---
## Definition

Take the [Balogh space](../balogh-dowker/index.md) as $S$ in the [ultrafilter bridge tree construction](../bridge-tree-point/index.md). Attach one bridge at each starting point and subsequently at each new vertex, with the same marked points $a_n$ in every attachment.
