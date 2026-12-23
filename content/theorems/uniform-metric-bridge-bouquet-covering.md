---
name: Covering properties of uniform metric bridge bouquets
kind: transfer
operator: uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.MetricBridge.final_covering_transfers
lean_proof: "TopologyByExample.MetricBridge.final_covering_transfers (A := TopologyByExample.SequentialBridge.I) X"
---
## Statement

Let $X$ be a nonempty space. The [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ has the same property.

## Proof

The model of this bouquet is the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md). It is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md) and [connected](../spaces/uniform-metric-bridge-tree/biconnected.md), and every subset of its set of apexes is closed. The proof for the [countable metric bridge bouquet](countable-metric-bridge-bouquet-covering.md) uses nothing else about the model, so it applies here. $\blacksquare$
