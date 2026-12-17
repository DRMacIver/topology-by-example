---
name: Rationally tilted sheets of the Knaster–Kuratowski fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KnasterKuratowskiSheets.Sheets
  module: TopologyByExample.Spaces.SheetWedge
forms:
  subject: the union of rationally tilted sheets
---
## Definition

Let $K$ be the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md)
with apex $a$. For each $q\in\mathbb Q$ take the graph of
$z\mapsto q\,d(z,a)$ over $K$. Give the union $X$ of these graphs the
subspace topology from $\mathbb R^3$.

## Description

All the sheets meet at $(a,0)$, a [dispersion point](has-dispersion-point.md).
Varying the slope makes every sheet [nowhere dense](second-category.md)
in their union.
