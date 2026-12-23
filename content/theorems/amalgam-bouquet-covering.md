---
name: Covering properties of amalgam bouquets
kind: transfer
operator: amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.LiphamAmalgam.final_covering_transfers
lean_proof: "TopologyByExample.LiphamAmalgam.final_covering_transfers X"
---
## Statement

Let $X$ be a nonempty space. The [amalgam bouquet](../operators/amalgam-bouquet.md) over $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ has the same property.

## Proof

The model of this bouquet is the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md) and [connected](../spaces/cantor-tree-metric-amalgam/biconnected.md), and every subset of its set of ports is closed. The proof for the [countable metric bridge bouquet](countable-metric-bridge-bouquet-covering.md) uses nothing else about the model, so it applies here with ports in place of apexes. $\blacksquare$
