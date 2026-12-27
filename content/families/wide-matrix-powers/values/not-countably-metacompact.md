---
property: countably-metacompact
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.PowerRows.not_countablyMetacompact
lean_proof: "TopologyByExample.PowerRows.not_countablyMetacompact m A"
---
Since $X_M$ [fails countable compactness](../results/noncompact.md)
and is Hausdorff, it contains a
[closed copy of discrete $\mathbb N$](../../../theorems/non-countably-compact-t1-closed-discrete-naturals.md).
Thus $X_M^A$ contains a closed copy of $\mathbb N^A$, which
[fails countable metacompactness](../../../theorems/uncountable-naturals-power-not-countably-metacompact.md)
when $A$ is uncountable. Countable metacompactness
[passes to closed subspaces](../../../theorems/closed-subspace-countably-metacompact.md). $\blacksquare$
