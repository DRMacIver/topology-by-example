---
name: Normal and paracompact tilted sheet bouquets
kind: transfer
operator: tilted-sheet-bouquet
clauses:
  - [~arg1.normal, result.normal]
  - [~arg1.normal, ~arg1.paracompact, result.paracompact]
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.SheetBouquet.final_normality
lean_proof: "TopologyByExample.SheetBouquet.final_normality X"
---
## Statement

The [tilted sheet bouquet](../operators/tilted-sheet-bouquet.md) over a [normal](../properties/normal.md) space is normal, and over a [paracompact](../properties/paracompact.md) normal space it is paracompact. The bouquet over a space $X$ is [completely normal](../properties/completely-normal.md) or [perfectly normal](../properties/perfectly-normal.md) if and only if $X$ is.

## Proof

The space $Y$ of which the bouquet contains copies is the [union of the rationally tilted sheets of the Knaster–Kuratowski fan](../spaces/rationally-tilted-sheets/index.md). It is [metrizable](../spaces/rationally-tilted-sheets/metrizable.md) and connected with more than one point, and the set $P$ has two points. The [proof for the countable metric bridge bouquet](countable-metric-bridge-bouquet-separation.md) uses only that the model is metrizable and that all subsets of $P$ are closed. So it applies here. $\blacksquare$
