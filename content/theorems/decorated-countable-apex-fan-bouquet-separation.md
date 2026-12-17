---
name: Separation and covering properties of decorated countable-apex fan bouquets
kind: transfer
operator: decorated-countable-apex-fan-bouquet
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
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.t1 (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X, fun _ ↦ TopologyByExample.LiphamBouquet.normal (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X, fun _ _ ↦ TopologyByExample.LiphamBouquet.para (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X, (TopologyByExample.LiphamBouquet.complete (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X).mp, (TopologyByExample.LiphamBouquet.complete (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X).mpr, (TopologyByExample.LiphamBouquet.perfect (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X).mp, (TopologyByExample.LiphamBouquet.perfect (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X).mpr⟩"
---
## Statement

The [decorated countable-apex fan bouquet](../operators/decorated-countable-apex-fan-bouquet.md)
preserves $T_1$ and normality and takes normal paracompact spaces to
paracompact spaces. Complete normality and perfect normality each hold
exactly when they hold for the label space.

## Proof

The [countable-apex fan tree](../spaces/countable-apex-fan-tree/index.md) is perfectly normal
and paracompact. Its apexes form a closed discrete set.
As for the [decorated bridge bouquet](decorated-bridge-bouquet-separation.md),
the marks form a closed discrete set on both sides of the identification.
Indeed they meet any other test fan only at its attachment point and
miss every foot. The attachment preserves perfect normality and
paracompactness and the apexes remain closed discrete.
Apply the [separation and refinement arguments for port replacement](uniform-bridge-bouquet-separation.md).
$\blacksquare$
