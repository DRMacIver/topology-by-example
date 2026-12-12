---
value: false
status: lean
lean: TopologyByExample.HomeoGroups.complement_not_compactOpenHomeoGroup
---
## Proof

Both $7$ and $15/2$ belong to $A$. Hence the irrationals in $(7,15/2)$
form a clopen subspace $B$ of $\mathbb{R} \setminus A$. This nonempty
$G_\delta$ subset of the real line is Polish. Intervals with rational
endpoints give a clopen base in $B$. Each nonempty basic open set has
a rational limit point in $\mathbb{R}$, so no compact subset of $B$
can contain such a set.

Thus $B$ is a nonempty zero-dimensional nowhere locally compact Polish
space, hence homeomorphic to [Baire space](../baire-space/index.md).
The compact-open group property [fails for Baire space](../baire-space/compact-open-homeo-group.md)
and [passes to clopen subspaces](../../theorems/clopen-subspace-compact-open-homeo-group.md).
It therefore fails for $\mathbb{R} \setminus A$. $\blacksquare$
