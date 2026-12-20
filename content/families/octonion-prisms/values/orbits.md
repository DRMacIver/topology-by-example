---
property: finitely-many-orbits
value: true
when: [plain]
status: lean
lean: TopologyByExample.OctonionPrisms.orbits
lean_proof: "(TopologyByExample.OctonionPrisms.orbits circle o hf).mpr h_plain"
---
Choose a point of the prism, taking the gluing point if an arc
is attached. Write its coordinates as $(v,s,t)$ in $G\times I^2$.

*The group coordinate.* Translations make $G$ homogeneous. As a
compact [CW-complex](cw.md), it is therefore a
[manifold without boundary](../../../theorems/cw-compact-homogeneous-implies-manifold.md).
Homeomorphisms of $G$ fixing $v$ act transitively on $G\setminus\{v\}$.
Indeed, around each point of the complement take a chart avoiding
$v$. The [homeomorphisms supported in a chart ball](../../../theorems/locally-n-euclidean-connected-t2-implies-homogeneous.md)
move the point to any sufficiently close point, so the orbits there
are open. The complement is connected since a
[compact homogeneous space has no cut point](../../../theorems/compact-homogeneous-implies-no-cut-point.md).
Thus it forms a single orbit.

*The interval coordinates.* Increasing piecewise linear
homeomorphisms fixing $s$ act transitively on each open interval
between consecutive points of $\{0,s,1\}$ and fix each point
of this finite set. The same holds for $t$.
Taking products of the three actions gives finitely many orbits
on $P$. These maps extend by the identity on an attached arc.
Increasing homeomorphisms of the arc fixing the prism can also
move any interior point of the arc to any other, so the arc adds
at most two more orbits. $\blacksquare$
