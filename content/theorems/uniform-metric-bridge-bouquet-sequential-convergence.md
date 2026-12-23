---
name: Tightness and sequences in uniform metric bridge bouquets
kind: transfer
operator: uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.sequential, result.sequential]
  - [~result.sequential, arg1.sequential]
  - [~arg1.t1, ~result.frechet-urysohn, arg1.discrete]
status: lean
lean: TopologyByExample.MetricBridge.final_convergence_transfers
lean_proof: "TopologyByExample.MetricBridge.final_convergence_transfers (A := TopologyByExample.SequentialBridge.I) X"
---
## Statement

Let $X$ be a nonempty space. The [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $X$ is [countably tight](../properties/countable-tightness.md) or [sequential](../properties/sequential.md) if and only if $X$ has the same property. If $X$ is a [$T_1$ space](../properties/t1.md) and the bouquet is a [Fréchet–Urysohn space](../properties/frechet-urysohn.md), then $X$ is [discrete](../properties/discrete.md).

## Proof

The model of this bouquet is the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md). It is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md) and [connected](../spaces/uniform-metric-bridge-tree/biconnected.md), and every subset of its set of apexes is closed. The proof for the [countable metric bridge bouquet](countable-metric-bridge-bouquet-sequential-convergence.md) uses nothing else about the model, so it applies here. $\blacksquare$
