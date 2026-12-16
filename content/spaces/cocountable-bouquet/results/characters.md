---
name: Infinitely many characters of the fundamental group
status: lean
lean: TopologyByExample.CocountableBouquet.infinite_characters
order: 1
---
## Statement

The fundamental group of the [cocountable bouquet](../index.md)
at $o$ admits infinitely many distinct homomorphisms to
$\mathbb Z/2\mathbb Z$.

## Proof

For each branch compose the homomorphism induced by the
[retraction onto it](../semilocally-simply-connected.md) with a
[surjection onto the group of order two](../../../theorems/two-level-group-quotient.md).
The resulting homomorphism takes a nonzero value on some loop
contained in this branch. Every other branch retraction sends that
loop to the constant loop. Thus the homomorphisms are pairwise distinct.
$\blacksquare$
