---
name: Ultrafilter bridge tree over Bing’s Example H
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BridgeProfiles.BingH
  module: TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
forms:
  subject: the ultrafilter bridge tree over Bing’s Example H
---
## Definition

Take [Bing’s Example H](../bing-example-h/index.md) as $S$ in the
[ultrafilter bridge tree construction](../bridge-tree-point/index.md). Attach one bridge at each
starting point and subsequently at each new vertex, with the same marked points $a_n$ in every
attachment.
