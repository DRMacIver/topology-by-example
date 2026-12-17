---
name: Cardinality of uniform metric bridge bouquets
kind: transfer
operator: uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.MetricBridge.over_size_le_two_pow_c
lean_proof: "TopologyByExample.MetricBridge.over_size_le_two_pow_c TopologyByExample.MetricBridge.uFrame TopologyByExample.MetricBridge.size_uniform X"
---
## Statement

For nonempty $X$ the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) has cardinality bounded below by $|X|$ and above by $\max\{|X|,2^{\mathfrak c}\}$.

## Proof

The bouquet embeds $X$ as its spine and is covered by $|X|$ copies of the model. $\blacksquare$
