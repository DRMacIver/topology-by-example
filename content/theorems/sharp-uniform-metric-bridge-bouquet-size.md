---
name: Cardinality of sharp uniform metric bridge bouquets
kind: transfer
operator: sharp-uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.SharpBouquet.size_le_two_pow_c
lean_proof: "TopologyByExample.SharpBouquet.size_le_two_pow_c X (TopologyByExample.LiphamBouquet.port TopologyByExample.MetricBridge.uFrame) (TopologyByExample.SharpBouquet.secondPort TopologyByExample.MetricBridge.uFrame) false TopologyByExample.MetricBridge.size_uniform"
---
## Statement

For nonempty $X$, the [sharp uniform metric bridge bouquet](../operators/sharp-uniform-metric-bridge-bouquet.md) has cardinality bounded below by $|X|$
and above by $\max\{|X|,2^{\mathfrak c}\}$.

## Proof

The bouquet embeds $X$ as its spine and is covered by $|X|$ copies of the model, which has
cardinality at most $2^{\mathfrak c}$. $\blacksquare$
