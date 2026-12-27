---
name: Local rigidity of the parameter projection
kind: general
concerns:
  properties: [path-connected, contractible]
  spaces: [rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.projection_of_open
---
## Statement

If $U$ is open in the [rigid parameter space](../spaces/rigid-parameter-space/index.md)
and $f:U\to B$ is homotopic to the inclusion, then $p\circ f=p|_U$.

## Proof

Compose the homotopy with the first coordinate of each cell.
This gives the [circle-coordinate criterion](rigid-parameter-cofinite.md)
with no exceptions. $\blacksquare$
