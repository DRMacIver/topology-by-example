---
value: true
status: lean
lean: TopologyByExample.SharedInterval.Fort.compactOpen
---
Write $F$ for the original Fortissimo space. Its points are exactly
the closed points. Hence a homeomorphism preserves $F$ and fixes
its unique nonisolated point. On $F$, prescribing the image of any
one point is an open condition by evaluation at the relatively
isolated points. The complement is an open sum of intervals. Its
homeomorphism group is a topological group in the compact-open
topology by local compactness, local connectedness and Hausdorffness.
Restriction to this sum is continuous since the sum is open.

These two observations suffice to test continuity of multiplication
and inversion. Indeed, consider $h(K)\subseteq V$ with $K$ compact
and $V$ open. The set $K\cap F$ is
[finite](../../families/fortissimo-spaces/values/anticompact.md).
Prescribing the images of its points also ensures that all their
generalisations go into $V$. The part of $K$ left over is compact
in the open sum, so the remaining condition is a compact-open test
on the restriction.

To see compactness of this remainder, suppose $K$ meets $F$.
First remove the open common interval. What remains projects
continuously to $F$ by collapsing the private intervals. Its image
is compact and therefore finite. The fibres above $K\cap F$ are
relatively open since this finite image is discrete. Removing
them leaves a compact set. $\blacksquare$
