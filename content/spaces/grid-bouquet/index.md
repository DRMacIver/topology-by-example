---
name: Bouquet of rational grids
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GridAttachment.Bouquet
  module: TopologyByExample.Spaces.GridAttachment
forms:
  subject: the bouquet of rational grids
---
## Definition

Take a [rational grid](../rational-grid/index.md) as the central grid.
Attach countably many further grids by identifying their origins with
the origin of the central grid. Give the union the final topology. A set
is open exactly when its inverse image in each grid is open.

## Description

The bouquet is [Fréchet–Urysohn](frechet-urysohn.md) but
[not first countable](first-countable.md). It is
[meagre in itself](second-category.md), even though it is
[locally path connected](locally-path-connected.md).
