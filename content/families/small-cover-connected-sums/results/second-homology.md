---
name: Second integral homology is nonzero
status: lean
lean: TopologyByExample.BlowUp.CoverExample.second
order: 3
---
## Statement

$H_2(C_r;\mathbb Z)\ne0$.

## Proof

The [face complex retraction](../../../theorems/face-pair-sum-retraction.md)
places the barycentric subdivision of $|D|$ in $C_r$ as a
retract. The inclusion induces a split injection in homology.
The [suspended plane](../../manifold-products/values/connected.md)
has [second integral homology of order two](../../../spaces/suspended-projective-plane/torsion-free-homology.md),
and barycentric subdivision preserves this group. $\blacksquare$
