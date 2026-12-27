---
name: Simply connected path components in extremally disconnected spaces
kind: general
concerns: {properties: [extremally-disconnected, locally-path-connected, semilocally-simply-connected, simply-connected]}
status: lean
lean: TopologyByExample.ExtremallyDisconnectedCovers.simplyConnected_pathComponent
---
## Statement

Every path component of an
[extremally disconnected](../properties/extremally-disconnected.md),
[locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
space is [simply connected](../properties/simply-connected.md).

## Proof

Let $P$ be a path component. Local path connectedness makes $P$ open
and passes to $P$. Extremal disconnectedness passes to $P$ by applying
the [local homeomorphism result](extremally-disconnected-local-homeomorphism.md)
to its inclusion.

The semilocal loop condition also passes to $P$. Intersect a
neighbourhood giving that condition with $P$. A loop in the intersection
based at the chosen point admits a nullhomotopy in the whole space.
The homotopy square is path connected and its image meets $P$, so its
image lies in $P$. The
[simple connectivity criterion](extremally-disconnected-connected-locally-path-connected-semilocally-simply-connected-implies-simply-connected.md)
now applies to $P$. $\blacksquare$
