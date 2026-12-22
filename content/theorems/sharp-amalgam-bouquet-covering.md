---
name: Covering properties of sharp amalgam bouquets
kind: transfer
operator: sharp-amalgam-bouquet
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.LiphamAmalgam.metacompactSpace_iff
lean_proof: >-
  ⟨(TopologyByExample.LiphamAmalgam.metacompactSpace_iff X).mpr,
  (TopologyByExample.LiphamAmalgam.metacompactSpace_iff X).mp,
  (TopologyByExample.LiphamAmalgam.countablyMetacompactSpace_iff X).mpr,
  (TopologyByExample.LiphamAmalgam.countablyMetacompactSpace_iff X).mp,
  (TopologyByExample.LiphamAmalgam.countablyParacompactSpace_iff X).mpr,
  (TopologyByExample.LiphamAmalgam.countablyParacompactSpace_iff X).mp⟩
---
## Statement

The [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md) over a space $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ has the same property.

## Proof

The model of the bouquet is the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md), hence paracompact, Hausdorff and first countable, and its ports form a closed discrete set. The [proof for the sharp countable metric bridge bouquet](sharp-countable-metric-bridge-bouquet-covering.md) uses only these facts about the model and its apexes, together with the description of the neighbourhoods in the bouquet, which is the same here with ports in place of apexes. So it applies. $\blacksquare$
