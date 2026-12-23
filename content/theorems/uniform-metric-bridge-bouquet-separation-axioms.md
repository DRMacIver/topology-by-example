---
name: Separation axioms in uniform metric bridge bouquets
kind: transfer
operator: uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t2, result.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~result.normal, arg1.normal]
  - [~result.paracompact, arg1.paracompact]
  - [result.semiregular]
status: lean
lean: TopologyByExample.MetricBridge.final_separation_transfers
lean_proof: "TopologyByExample.MetricBridge.final_separation_transfers (A := TopologyByExample.SequentialBridge.I) X"
---
## Statement

Let $X$ be a nonempty space. If $X$ is [Hausdorff](../properties/t2.md), then so is the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $X$. The bouquet is a [Urysohn space](../properties/urysohn.md), [functionally Hausdorff](../properties/functionally-hausdorff.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property. If the bouquet is [normal](../properties/normal.md) or [paracompact](../properties/paracompact.md), then so is $X$. The bouquet is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

The model of this bouquet is the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md). It is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md) and [connected](../spaces/uniform-metric-bridge-tree/biconnected.md), and every subset of its set of apexes is closed. The proof for the [countable metric bridge bouquet](countable-metric-bridge-bouquet-separation-axioms.md) uses nothing else about the model, so it applies here. $\blacksquare$
