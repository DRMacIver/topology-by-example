---
name: One-point compactification of the Hewitt star condensation over the doubled-sequence circle
aliases: []
construction:
  operator: one-point-compactification
  args: [hewitt-star-doubled-circle]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OpcHewittStarDoubledCircle.nontrivial}
lean:
  type: TopologyByExample.OpcHewittStarDoubledCircle
  module: TopologyByExample.Spaces.OpcHewittCondensations
forms:
  subject: the one-point compactification of the Hewitt star condensation over the doubled-sequence circle
---
## Definition

Let $Y$ be the [Hewitt star condensation over the doubled-sequence circle](../hewitt-star-doubled-circle/index.md), and let $\infty$ be a point not in $Y$. The **one-point compactification of the Hewitt star condensation over the doubled-sequence circle** is the [one-point compactification](../../operators/one-point-compactification.md) $X = Y \cup \{\infty\}$.

## Description

This space is [strongly connected](strongly-connected.md), [injectively path connected](injectively-path-connected.md), [locally path connected](locally-path-connected.md), and [not locally injectively path connected](locally-injectively-path-connected.md). From its construction as a one-point compactification of a T₁, non-Hausdorff space, it is compact, T₁, not Hausdorff, paracompact, and countably metacompact. Being nontrivial and injectively path connected, it is path connected, locally connected, connected, and neither biconnected, scattered, nor totally path disconnected.
