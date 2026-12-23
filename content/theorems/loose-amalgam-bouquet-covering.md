---
name: Covering properties of loose amalgam bouquets
kind: transfer
operator: loose-amalgam-bouquet
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.LiphamAmalgam.loose_covering
lean_proof: "TopologyByExample.LiphamAmalgam.loose_covering X"
---
## Statement

The [loose amalgam bouquet](../operators/loose-amalgam-bouquet.md) over a space $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ has the same property.

## Proof

The model of the bouquet is the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md), and every subset of its set of ports is closed. The proof for the [loose countable metric bridge bouquet](loose-countable-metric-bridge-bouquet-covering.md) uses only these facts about the model, with ports in place of apexes. $\blacksquare$
