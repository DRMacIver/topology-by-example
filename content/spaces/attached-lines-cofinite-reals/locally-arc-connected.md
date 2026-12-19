---
value: false
status: lean
lean: TopologyByExample.AttachedLines.not_locallyArcConnected
---
Suppose an [arc](../../properties/arc-connected.md) joins two distinct
points of the zero section. Every line the arc visits meets the arc
at its origin. Indeed, the line is closed since it projects to a
closed singleton in the cofinite base. The line without its origin
is open. If the arc missed the origin, its intersection with the
line would be both open and closed in the arc, and would omit at
least one endpoint. This contradicts connectedness.

Choose disjoint open neighbourhoods of the endpoints within the arc
and write them as traces of ambient open sets $U,V$. The traces of
$U,V$ on the zero section are both cofinite, so their intersection
contains all but finitely many points of the section. This intersection
misses the arc. Thus the arc meets the zero section in only finitely
many points.

The projection to the base is continuous since it is continuous on
the zero section and on each line. By the first paragraph the
projection of the arc is finite. A finite subspace of a $T_1$ space
is discrete, so the projection cannot be connected and contain two
distinct points.

Every open neighbourhood of a point of the zero section contains
another point of the section. No such neighbourhood is arc connected.
$\blacksquare$
