---
name: Paracompact sharp amalgam bouquets
kind: transfer
operator: sharp-amalgam-bouquet
clauses:
  - [~arg1.t2, ~arg1.paracompact, result.normal]
  - [~arg1.t2, ~arg1.paracompact, result.paracompact]
status: lean
lean: TopologyByExample.LiphamAmalgam.sharp_paracompact_transfers
lean_proof: "TopologyByExample.LiphamAmalgam.sharp_paracompact_transfers X"
---
## Statement

The [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md) over a [paracompact](../properties/paracompact.md) [Hausdorff space](../properties/t2.md) is paracompact and [normal](../properties/normal.md).

## Proof

The model of the bouquet is the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md), and every subset of its set of ports is closed. The argument for paracompact spaces in the [proof for the norm-shell bouquet](norm-shell-bouquet-separation.md) uses only that the model is paracompact and Hausdorff and that every subset of the set of ports is closed. So the bouquet is paracompact. It is also [Hausdorff](sharp-amalgam-bouquet-separation.md), and therefore normal. $\blacksquare$
