---
property: aspherical
value: true
status: lean
lean: TopologyByExample.AsphericalWedges.aspherical
lean_proof: "TopologyByExample.AsphericalWedges.aspherical m o"
---
First omit the cylinder. Each summand is
[aspherical](../../../theorems/kan-thurston-finite-orders.md).
The open star of a vertex in a finite simplicial complex contracts to
that vertex along straight segments, keeping the vertex fixed. Joining
the stars at $p$ gives such a neighbourhood for each successive wedge.

At every stage the wedge is a finite simplicial complex. At a point
in the interior of a face, the open star of that face contracts to the
point by straight segments in its cofaces. Subdivision gives arbitrarily
small such neighbourhoods. Thus the local hypotheses for
[asphericity of wedges](../../../theorems/wedge-aspherical.md) hold,
and induction proves asphericity.

If the [cylinder](../../../spaces/oscillating-cylinder/index.md)
is present, lower its height to zero and then contract the base
interval to $p$. This fixes $p$ throughout and extends by the identity
on the other summands. The resulting deformation retraction preserves
the higher homotopy groups. $\blacksquare$
