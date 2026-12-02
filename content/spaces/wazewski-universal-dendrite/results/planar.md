---
name: A closed embedding in the plane
status: lean
lean: TopologyByExample.UniversalDendriteConstruction.planar
references:
  - {source: nadler-continuum-theory, locator: "10.37, pp. 181–185"}
---
## Statement

There is a closed topological embedding $D_\omega\to\mathbb R^2$.

## Proof

The space $D_\omega$ is a [dendrite](dendrite.md), and
[every dendrite embeds as a closed subset of the plane](../../../theorems/dendrites-plane-embedding.md).
That construction approximates the source by finite arc hulls, embeds
each newly added arc as a short segment on a new line, and retains
positive separation bounds in the resulting uniform limit.
$\blacksquare$
