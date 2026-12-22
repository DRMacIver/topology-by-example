---
name: Metrizability and the size of neighbourhoods in sharp uniform metric bridge bouquets
kind: transfer
operator: sharp-uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.discrete, result.metrizable]
  - [~result.homogeneous, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.LiphamSharp.metrizable_of_discrete
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.LiphamSharp.metrizable_of_discrete X _ _
  TopologyByExample.MetricBridge.uFrame.closed,
  fun h ↦ by simpa using (TopologyByExample.LiphamSharp.size_of_homogeneous X
  TopologyByExample.MetricBridge.uFrame.closed h).trans
  (Cardinal.lift_le.mpr TopologyByExample.MetricBridge.size_uniform)⟩
---
## Statement

For nonempty $X$ the [sharp uniform metric bridge bouquet](../operators/sharp-uniform-metric-bridge-bouquet.md)
is metrizable if $X$ is discrete, and homogeneity of the bouquet implies $|X|\le 2^{\mathfrak c}$.

## Proof

Use the [proof for the countable metric bridge tree](sharp-countable-metric-bridge-bouquet-discrete.md).
The construction of the development only needs the metrizability of the model and
closed discreteness of the ports. For discrete $X$ the bouquet is again
[paracompact Hausdorff](sharp-uniform-metric-bridge-bouquet-separation.md).
The same comparison of neighbourhoods at a shared port and away from the ports gives
$|X|\le |Y|$ for a homogeneous bouquet, where the model $Y$ now has
[cardinality at most $2^{\mathfrak c}$](../spaces/uniform-metric-bridge-tree/cardinality-at-most-2-to-c.md).
$\blacksquare$
