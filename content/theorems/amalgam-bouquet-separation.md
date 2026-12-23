---
name: Normality of amalgam bouquets
kind: transfer
operator: amalgam-bouquet
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.normal, result.normal]
  - [~arg1.normal, ~arg1.paracompact, result.paracompact]
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.LiphamAmalgam.final_normality_transfers
lean_proof: "TopologyByExample.LiphamAmalgam.final_normality_transfers X"
---
## Statement

If $X$ is a [$T_1$ space](../properties/t1.md) or [normal](../properties/normal.md), then so is the [amalgam bouquet](../operators/amalgam-bouquet.md) over $X$. The bouquet over a [paracompact](../properties/paracompact.md) normal space is paracompact. The bouquet is [completely normal](../properties/completely-normal.md) or [perfectly normal](../properties/perfectly-normal.md) if and only if $X$ is.

## Proof

The model of the bouquet is the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md), and every subset of its set of ports is closed. The proof for the [countable metric bridge bouquet](countable-metric-bridge-bouquet-separation.md) uses only these facts about the model, with ports in place of apexes. $\blacksquare$
