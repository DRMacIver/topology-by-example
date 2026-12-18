---
value: true
status: lean
lean: instance
---
For each $i$ retract the wedge onto $D_i$ by sending every other arm
to $p$. The inverse image of an open set in $D_i$ is that same set
if it misses $p$, and otherwise includes all the other arms as well.
Thus each retraction is continuous.

A sequence converging to two points would project to a sequence
converging to both images in every arm. In each arm
[compact sets are finite](../ultrafilter-block-tree/anticompact.md)
and [singletons are closed](../ultrafilter-block-tree/t1.md), so a
[convergent sequence is eventually equal to its limit](../../theorems/anticompact-t1-implies-sequentially-discrete.md).
The two points therefore have the same image under every retraction.
Since the retractions separate points, the two points coincide.
$\blacksquare$
