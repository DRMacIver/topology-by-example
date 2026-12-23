---
name: Convergent sequences in sharp amalgam bouquets
kind: transfer
operator: sharp-amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.LiphamAmalgam.both_not_sequentiallyDiscreteSpace
lean_proof: "TopologyByExample.LiphamAmalgam.both_not_sequentiallyDiscreteSpace X false"
---
## Statement

The [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md) over a nonempty space is not [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

The bouquet contains a copy of its model, the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). This space is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md) and [connected](../spaces/cantor-tree-metric-amalgam/biconnected.md) with more than one point. So it has a point that is not isolated and a sequence of other points that converges to it. $\blacksquare$
