---
name: Paths in a disk avoiding a totally disconnected set
kind: general
concerns: {properties: [path-connected, totally-disconnected]}
status: lean
lean: TopologyByExample.FixedPointIndex.ArcAvoidance.joinedIn_disk
---
## Statement

Let $D$ be an open disk in the plane and $K$ a closed
[totally disconnected](../properties/totally-disconnected.md)
subset of the plane. Every two points of $D\setminus K$ can be
joined by a path in $D\setminus K$.

## Proof

Map $D$ homeomorphically onto the plane, and let $F$ be the
image of $D\cap K$. It is closed and totally disconnected.
The complement of $F$ is open, so its path components are open.
If it had two or more, take one as $U$ and the union of the
others as $V$. The complement of these
[two disjoint nonempty open sets](plane-open-separation-continuum.md)
would contain a nondegenerate continuum. This is impossible
since the complement is $F$. Pull back a path by the
homeomorphism. $\blacksquare$
