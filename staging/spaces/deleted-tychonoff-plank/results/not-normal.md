---
name: An open subspace of a compact Hausdorff space that is not normal
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.isOpen_and_not_normalSpace
order: 1
---
## Statement

The deleted plank $D$ is an open subspace of the plank $T$, and it is not
[normal](../../../properties/normal.md).

## Proof

The plank is a product of two Hausdorff spaces, so it is Hausdorff and its points are closed;
hence $D$, the complement of the corner, is open in $T$. The deleted plank is not normal, by the
result that [the deleted plank is not normal](../../tychonoff-plank/results/deleted-plank-not-normal.md):
the right edge and the top edge are disjoint closed subsets of $D$ without disjoint
neighbourhoods. $\blacksquare$

The plank is compact and Hausdorff, hence normal, since
[compact Hausdorff spaces are normal](../../../theorems/compact-t2-implies-normal.md). So
normality does not pass to open subspaces, even of compact Hausdorff spaces.
