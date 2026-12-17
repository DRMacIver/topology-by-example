---
name: Ultrafilter bridge tree over the Tychonoff plank and the countable ordinals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BridgeProfiles.PlankOrdinal
  module: TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
forms:
  subject: the ultrafilter bridge tree over the Tychonoff plank and the countable ordinals
---
## Definition

Take the disjoint sum of the [Tychonoff plank](../tychonoff-plank/index.md) and the
[space of countable ordinals](../omega-one/index.md) as $S$ in the
[ultrafilter bridge tree construction](../bridge-tree-point/index.md). Attach one bridge at each
starting point and subsequently at each new vertex, with the same marked points $a_n$ in every
attachment.
