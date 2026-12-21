---
value: true
status: lean
lean: TopologyByExample.Zigzag.circle_coherent
---
A convergent ultrafilter contains a single circle, since each
point has a neighbourhood meeting only finitely many circles.
On that circle it converges to a point $y$ by compactness.

Every neighbourhood of a point $x$ contains a neighbourhood
with closed trace on every circle. First shrink to an open
neighbourhood. On an open edge use a closed
neighbourhood in the edge. At a vertex take a closed neighbourhood
in the vertex trace and add its copy on the outgoing edge and
its inverse image under squaring on the incoming edge.

If $x$ is also a limit of the ultrafilter, each of these closed
traces on the chosen circle belongs to the restricted ultrafilter,
hence contains $y$. Thus $y$ specialises to every other limit.
The [directed-limit criterion](../../theorems/coherent-directed-limits.md) gives coherence. $\blacksquare$
