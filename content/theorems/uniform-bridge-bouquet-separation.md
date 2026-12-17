---
name: Separation and covering properties of uniform bridge bouquets
kind: transfer
operator: uniform-bridge-bouquet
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
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.t1 TopologyByExample.LiphamBouquet.uniform X, fun _ ↦ TopologyByExample.LiphamBouquet.normal TopologyByExample.LiphamBouquet.uniform X, fun _ _ ↦ TopologyByExample.LiphamBouquet.para TopologyByExample.LiphamBouquet.uniform X, (TopologyByExample.LiphamBouquet.complete TopologyByExample.LiphamBouquet.uniform X).mp, (TopologyByExample.LiphamBouquet.complete TopologyByExample.LiphamBouquet.uniform X).mpr, (TopologyByExample.LiphamBouquet.perfect TopologyByExample.LiphamBouquet.uniform X).mp, (TopologyByExample.LiphamBouquet.perfect TopologyByExample.LiphamBouquet.uniform X).mpr⟩"
---
## Statement

The [uniform bridge bouquet](../operators/uniform-bridge-bouquet.md)
preserves $T_1$ and normality and takes normal paracompact spaces to
paracompact spaces. It is completely normal or perfectly normal exactly
when its label space has the corresponding property.

## Proof

The spine is the disjoint sum of the label space and a discrete set
of shared apexes. Its inclusion is a closed embedding since every
subset of the apexes is closed in the tree. This gives both converses
and reduces closedness of points to the traces on the spine and trees.

For normality, separate closed sets first on the spine. In each tree
prescribe the resulting open traces on the apexes. Add the prescribed
apexes to the two sets to be separated and use normality there, deleting
any unwanted apexes from the two open sets. For complete normality the
same argument works for separated sets after shrinking the open sets
on the spine to avoid the closures of the opposite sets.

For perfect normality write the closed trace on the spine as a countable
intersection of open sets. In each copy do the same for the closed trace
enlarged by all apexes. At each step delete from these open sets the
apexes missing from the corresponding open set on the spine. The traces
now agree and their intersection is the original closed set.

Given an open cover, take a locally finite open refinement on the spine.
In each tree expand the apexes to a discrete family of open neighbourhoods.
Extend each refinement member by the neighbourhoods of the apexes it
contains and intersect with its original cover member. Local finiteness
persists by discreteness in each copy and by the same extension applied
to neighbourhoods on the spine. Inside the union take a closed neighbourhood
of the spine. Refine the cover separately in each tree and subtract this
closed neighbourhood from the new sets. These additional sets cover the
remainder and are locally finite since they miss a neighbourhood of the
spine. $\blacksquare$
