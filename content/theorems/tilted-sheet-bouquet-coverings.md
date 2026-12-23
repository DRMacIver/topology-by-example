---
name: Covering properties of tilted sheet bouquets
kind: transfer
operator: tilted-sheet-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.SheetBouquet.final_coverings
lean_proof: "TopologyByExample.SheetBouquet.final_coverings X"
---
## Statement

Let $X$ be a nonempty space. The [tilted sheet bouquet](../operators/tilted-sheet-bouquet.md) over $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ has the same property.

## Proof

The space $Y$ of which the bouquet contains copies is the [union of the rationally tilted sheets of the Knaster–Kuratowski fan](../spaces/rationally-tilted-sheets/index.md). It is [metrizable](../spaces/rationally-tilted-sheets/metrizable.md) and connected with more than one point, and the set $P$ has two points. The [proof for the countable metric bridge bouquet](countable-metric-bridge-bouquet-covering.md) uses only that the model is metrizable and connected with more than one point and that all subsets of $P$ are closed. So it applies here. $\blacksquare$
