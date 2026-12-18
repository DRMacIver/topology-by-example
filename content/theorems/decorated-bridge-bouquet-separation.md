---
name: Separation and covering properties of decorated bridge bouquets
kind: transfer
operator: decorated-bridge-bouquet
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
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.t1 (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen) X, fun _ ↦ TopologyByExample.LiphamBouquet.normal (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen) X, fun _ _ ↦ TopologyByExample.LiphamBouquet.para (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen) X, (TopologyByExample.LiphamBouquet.complete (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen) X).mp, (TopologyByExample.LiphamBouquet.complete (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen) X).mpr, (TopologyByExample.LiphamBouquet.perfect (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen) X).mp, (TopologyByExample.LiphamBouquet.perfect (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen) X).mpr⟩"
---
## Statement

The [decorated bridge bouquet](../operators/decorated-bridge-bouquet.md)
preserves $T_1$ and normality and takes normal paracompact spaces to
paracompact spaces. It is completely normal or perfectly normal exactly
when the label space has the corresponding property.

## Proof

Every subset of the marks is closed on either side of the gluing.
In the tree this follows by testing on the rows. Only the chosen row
meets the marks away from $q$, and the marked points miss the feet.
Both summands thus embed as closed subspaces. The union is perfectly
normal, since closed sets can be separated in the disjoint sum and
closed images of complements give open neighbourhoods in the quotient.
The same procedure applied to countable intersections gives the
$G_\delta$ property for closed sets.

For paracompactness assign each mark to one member of an open cover
and remove it from the others. Locally finite open refinements on
the two sides indexed by the resulting cover agree at the marks.
Their unions are open and locally finite because both sides are closed.
The apexes still form a closed discrete set, so the
[argument for uniform bridge bouquets](uniform-bridge-bouquet-separation.md)
applies to the enlarged tree. $\blacksquare$
