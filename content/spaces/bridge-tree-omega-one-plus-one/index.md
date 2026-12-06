---
name: Ultrafilter bridge tree over $[0, \omega_1]$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BridgeProfiles.ClosedOrdinal
  module: TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
forms:
  subject: the ultrafilter bridge tree over $[0, \omega_1]$
---
## Definition

Take the [closed ordinal space $[0, \omega_1]$](../omega-one-plus-one/index.md) as $S$ in the
[ultrafilter bridge tree construction](../bridge-tree-point/index.md). Attach one bridge at each
starting point and subsequently at each new vertex, with the same marked points $a_n$ in every
attachment.
