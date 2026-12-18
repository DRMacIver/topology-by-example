---
name: Testing asphericity on refined path components
kind: general
concerns:
  properties: [aspherical, locally-path-connected]
status: lean
lean: TopologyByExample.OrderedContraction.of_layers
---
## Statement

If every [refined path component](path-component-refinement.md) of
$X$ is [aspherical](../properties/aspherical.md), then so is $X$.

## Proof

Consider a map of the $n$-cube into $X$ taking the boundary to $x$,
where $n\ge 2$. Its image is in the path component of $x$, and the
map remains continuous into the refined component since the cube
is locally path connected. A nullhomotopy relative to the boundary
in that component projects to one in $X$. $\blacksquare$
