---
name: Complete arc space over Rudin's Dowker space plus an isolated point
construction:
  operator: sum
  args: [rudin-arc-space, one-point-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RudinArcPlusIsolated.Space
  module: TopologyByExample.Spaces.FrontierSpaces5
forms:
  subject: the disjoint sum of the complete arc space over Rudin's Dowker space and a one-point space
---
## Definition

Let $A$ be the [complete arc space over Rudin's Dowker space](../rudin-arc-space/index.md), and let $\{*\}$ be the [one-point space](../one-point-space/index.md). The space is their [disjoint sum](../../operators/sum.md) $X = A \sqcup \{*\}$, obtained by adjoining a single isolated point to $A$.

## Description

This space is [Hausdorff](t2.md), [normal](normal.md), and [locally injectively path connected](locally-injectively-path-connected.md), and [has an isolated point](has-isolated-point.md), but is [not countably metacompact](countably-metacompact.md).
