---
name: Separation and covering properties of fan test bouquets
kind: transfer
operator: fan-test-bouquet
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
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.t1 TopologyByExample.LiphamBouquet.tests X, fun _ ↦ TopologyByExample.LiphamBouquet.normal TopologyByExample.LiphamBouquet.tests X, fun _ _ ↦ TopologyByExample.LiphamBouquet.para TopologyByExample.LiphamBouquet.tests X, (TopologyByExample.LiphamBouquet.complete TopologyByExample.LiphamBouquet.tests X).mp, (TopologyByExample.LiphamBouquet.complete TopologyByExample.LiphamBouquet.tests X).mpr, (TopologyByExample.LiphamBouquet.perfect TopologyByExample.LiphamBouquet.tests X).mp, (TopologyByExample.LiphamBouquet.perfect TopologyByExample.LiphamBouquet.tests X).mpr⟩"
---
## Statement

The [fan test bouquet](../operators/fan-test-bouquet.md)
preserves $T_1$ and normality and takes normal paracompact spaces to
paracompact spaces. Complete normality and perfect normality each hold
exactly when they hold for the label space.

## Proof

The [fan test tree](../spaces/fan-test-tree/index.md) is perfectly normal
and paracompact. Its apexes form a closed discrete set.
Apply the [separation and refinement arguments for port replacement](uniform-bridge-bouquet-separation.md).
$\blacksquare$
