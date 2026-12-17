---
name: Separation and covering properties of countable-apex fan bouquets
kind: transfer
operator: countable-apex-fan-bouquet
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.normal, result.normal]
  - [~arg1.normal, ~arg1.paracompact, result.paracompact]
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.LiphamBouquet.para
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.t1 TopologyByExample.CountableFanTree.frame X, fun _ ↦ TopologyByExample.LiphamBouquet.normal TopologyByExample.CountableFanTree.frame X, fun _ _ ↦ TopologyByExample.LiphamBouquet.para TopologyByExample.CountableFanTree.frame X, (TopologyByExample.LiphamBouquet.complete TopologyByExample.CountableFanTree.frame X).mp, (TopologyByExample.LiphamBouquet.complete TopologyByExample.CountableFanTree.frame X).mpr, (TopologyByExample.LiphamBouquet.perfect TopologyByExample.CountableFanTree.frame X).mp, (TopologyByExample.LiphamBouquet.perfect TopologyByExample.CountableFanTree.frame X).mpr⟩"
---
## Statement

The [countable-apex fan bouquet](../operators/countable-apex-fan-bouquet.md)
preserves $T_1$ and normality and takes normal paracompact spaces to
paracompact spaces. Complete normality and perfect normality each hold
exactly when they hold for the label space.

## Proof

The [countable-apex fan tree](../spaces/countable-apex-fan-tree/index.md) is perfectly normal
and paracompact. Its apexes form a closed discrete set.
Apply the [separation and refinement arguments for port replacement](uniform-bridge-bouquet-separation.md).
$\blacksquare$
