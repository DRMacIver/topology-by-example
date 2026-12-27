---
property: connected
value: true
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.connected
lean_proof: TopologyByExample.BlowUp.Examples.CircleHandle.connected k r
---
The [manifold of pairs is path connected](../../order-complex-blow-ups/values/connected.md).
Removing the centre of the chosen simplex leaves it path
connected. Indeed a path to the centre enters the open simplex
before first reaching the centre, and the punctured open
simplex is path connected. Deform radially to the exterior
of the open simplex. The other end of the cylinder is the
path-connected wedge of the two sphere axes. Thus $C$ is
path connected.

The same puncturing argument works at the centre of the
open cylinder cell. By [blow-down](../../../theorems/blow-up-down.md)
its complement is homeomorphic to $T$ minus the exceptional
divisor. Each point of the divisor can be joined to this
complement along a radius. $\blacksquare$
