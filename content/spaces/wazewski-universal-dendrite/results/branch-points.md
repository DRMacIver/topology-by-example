---
name: Exact branch-point characterization
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.branch_characterization
references:
  - {source: nadler-continuum-theory, locator: "10.37 and the characterization following it, pp. 181–185"}
---
## Statement

The branch points of $D_\omega$ are exactly the points of $P$.
This set is countable. Removing any of its points leaves countably
infinitely many connected components; removing any other point leaves
at most two.

## Proof

Fix $c\in P$. Infinitely many new intervals are attached at $c$.
For each such attachment, take the points whose coordinate on that new
interval is positive. Its inverse image in the limit is an open set
whose closure adds only $c$. The retained tip belongs to this set.
Regions belonging to different attachments at $c$ are disjoint: an
earlier region has zero new height at the later attachment center.
These regions are clopen in $D_\omega\setminus\{c\}$, so their tips
lie in distinct components. Hence there are infinitely many components.
There are at most countably many, since they are disjoint nonempty
open sets in a second-countable space.

At a finite stage, removing a nonport leaves at most two components.
This follows by induction over the attachments. Removing an old
noncenter leaves the old puncture pieces together with the new interval
on the piece containing its center. Removing an interior point of the
new interval leaves the lower part, containing the old space, and the
upper part. Endpoints contribute only one part. An attachment center
is already a port, so does not occur in this argument.

The retained finite stages form an increasing
[dense union](../../../theorems/retained-stage-union-dense.md).
If $c\notin P$, any retained stage containing $c$ has at most two
puncture components; a retained stage avoiding $c$ is connected and
lies in one component of the limit puncture. If the limit puncture had
three distinct components, their openness and density would give a
point in each from the retained-stage union. A common later stage
would meet all three, contradicting its two-component bound.
Thus precisely the ports are branch points. Finally, $P$ is a
countable union of the ranges of sequences. $\blacksquare$
