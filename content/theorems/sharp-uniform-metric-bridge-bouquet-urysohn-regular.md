---
name: Urysohn, regular and completely regular sharp uniform metric bridge bouquets
kind: transfer
operator: sharp-uniform-metric-bridge-bouquet
clauses:
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
status: lean
lean: TopologyByExample.MetricBridge.plain_separation_transfers
lean_proof: "TopologyByExample.MetricBridge.plain_separation_transfers (A := TopologyByExample.SequentialBridge.I) X false"
---
## Statement

The [sharp uniform metric bridge bouquet](../operators/sharp-uniform-metric-bridge-bouquet.md) over a space $X$ is a [Urysohn space](../properties/urysohn.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property.

## Proof

The model of the bouquet is the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md). It is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md), and every subset of its set of apexes is closed. The proof for the [sharp countable metric bridge bouquet](sharp-countable-metric-bridge-bouquet-urysohn-regular.md) uses only these facts. So it applies here. $\blacksquare$
