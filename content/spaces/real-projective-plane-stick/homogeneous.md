---
value: false
status: lean
lean: TopologyByExample.RP2Stick.nonhomogeneous
---
A *cut point* of a connected space is a point whose complement is not connected.
Write $X$ for the [real projective plane](../real-projective-plane/index.md), $v$ for the attachment point, and identify the attached interval
with $I$, with $0 = v$. The real projective plane has no cut point, since the complement of a point is the image of the two-sphere with two antipodal points removed.

Removing a point of $X$ other than $v$ from the whole space leaves a connected
subset of $X$ with the interval still attached at $v$, which is connected. The
point $v$ and the points of $(0,1)$ are cut points, and removing the free end $1$
leaves a connected set. So the cut points form the half-open interval $[0,1)$,
with $0 = v$.

A homeomorphism $h$ of the space maps cut points onto cut points, so it restricts
to a homeomorphism of $[0,1)$. Removing a point $t \in (0,1)$ disconnects $[0,1)$,
while removing $0$ does not, so $h(v) = v$. In particular no homeomorphism takes $v$ to the free end $1$. $\blacksquare$
