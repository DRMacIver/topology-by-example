---
name: 'The label-preserving variant'
order: 10
status: lean
lean: TopologyByExample.TwinPatches.split_label
---
## Statement

In the [scheduled construction](schedule.md) keep each block
and the code of each child, but replace the child's second coordinate
by the parent's second coordinate. The resulting system is split.

## Proof

Whether a child has children of its own depends only on its
code, so the [earlier stage condition](scheduling.md) still gives
well-foundedness. The [recursive construction](patches.md) therefore
applies with the same clopen blocks. By induction on the descent,
every point in a patch has its centre's binary coordinate.
Thus each slice is open, being a union of patches, and the two
slices are complementary. $\blacksquare$
