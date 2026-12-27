---
property: anticompact
value: true
when: [crowded, hausdorff]
status: lean
lean: TopologyByExample.ThinDeletion.anticompact
---
An infinite set in the Hausdorff space $X$ has a countably
infinite discrete subset $D$. For example, if the set itself
is not discrete, use a nonisolated point of it. Repeatedly
separate that point from a different point of the set in
the current neighbourhood, keeping one open piece for the
chosen point and continuing in the disjoint neighbourhood.

The set $D$ is nowhere dense in $X$. Otherwise, in a nonempty
open subset of its closure one could isolate a point of $D$
from the other points of $D$. Removing that point leaves a
nonempty open set by crowdedness, contradicting density.
Thus $D$ is [closed discrete](../results/closed-discrete.md)
in the refinement, which precludes compactness of the
infinite set. $\blacksquare$
