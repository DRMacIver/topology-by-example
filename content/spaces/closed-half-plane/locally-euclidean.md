---
value: false
status: lean
lean: TopologyByExample.LocalMore.closedPlane
---
## Proof

Suppose the origin in the closed upper half-plane has a chart onto an open
subset of some $\mathbb R^n$. Its domain contains an interior point $y$.
In chart coordinates, translate the image of the origin to the image of $y$.
Restricting to a sufficiently small open neighbourhood gives a homeomorphism
onto an open neighbourhood of $y$ lying entirely in the interior of the
half-plane.

Thus a small open half-disc about the origin, including its diameter, maps
homeomorphically onto an open neighbourhood of $y$ in the plane. Removing
the origin leaves a star-shaped set, since a straight segment from any of
its points to a fixed point above the diameter avoids the origin. So the
punctured image would be contractible. But it retracts by radial projection
onto a small circle about $y$, and [the circle is not contractible](../circle/contractible.md).
A contraction of the punctured image followed by the retraction would give
a contraction of the circle. $\blacksquare$
