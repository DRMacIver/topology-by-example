---
name: Comb of rational grids
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GridAttachment.Comb
  module: TopologyByExample.Spaces.GridAttachment
forms:
  subject: the comb of rational grids
---
## Definition

Take a [rational grid](../rational-grid/index.md) as the spine. For each
$n\in\mathbb N$, attach a further grid by identifying its origin with
$a_n=(1/(n+1),0)$ on the spine. Give the union the final topology. A set
is open exactly when its inverse image in each grid is open.

## Description

Moving the attachment points of the [bouquet of rational grids](../grid-bouquet/index.md)
along a convergent sequence produces a [sequential](sequential.md) space
that [fails the Fréchet–Urysohn property](frechet-urysohn.md).
