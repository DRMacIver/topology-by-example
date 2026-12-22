---
name: Homogeneity and separation in sharp uniform metric bridge bouquets
kind: transfer
operator: sharp-uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.separable]
  - [~result.homogeneous, arg1.locally-metrizable]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.normal, arg1.normal]
  - [~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.LiphamSharp.bridge_locallyMetrizable
lean_proof: >-
  ⟨TopologyByExample.LiphamSharp.not_separableSpace X,
  TopologyByExample.LiphamSharp.bridge_locallyMetrizable X,
  TopologyByExample.LiphamSharp.separation X _ _ TopologyByExample.MetricBridge.uFrame.closed⟩
---
## Statement

For nonempty $X$, the [sharp uniform metric bridge bouquet](../operators/sharp-uniform-metric-bridge-bouquet.md)
is nonseparable, can be [homogeneous](../properties/homogeneous.md) only if $X$ is
[locally metrizable](../properties/locally-metrizable.md), preserves complete regularity
and reflects normality and [paracompactness](../properties/paracompact.md).

## Proof

The [argument for the countable metric bridge tree](sharp-countable-metric-bridge-bouquet-symmetry.md)
uses only that the model is connected, nondegenerate, metrizable and nonseparable, with a
closed discrete set of ports. The [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md)
has these properties. Its apexes form the closed discrete set of ports, and
[metrizability](../spaces/uniform-metric-bridge-tree/metrizable.md) together with
[failure of the Lindelöf property](../spaces/uniform-metric-bridge-tree/lindelof.md)
rules out separability just as in that proof. $\blacksquare$
