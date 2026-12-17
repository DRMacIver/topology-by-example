---
name: One-point compactification of the Hewitt condensation over the Bernstein cone
aliases: []
construction:
  operator: one-point-compactification
  args: [hewitt-condensed-bernstein-cone]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OpcHewittCondensedBernsteinCone.nontrivial}
lean:
  type: TopologyByExample.OpcHewittCondensedBernsteinCone
  module: TopologyByExample.Spaces.OpcHewittCondensations
forms:
  subject: the one-point compactification of the Hewitt condensation over the Bernstein cone
---
## Definition

Let $Y$ be the [Hewitt base condensation over the uniform cone of Bernstein's connected set](../hewitt-condensed-bernstein-cone/index.md), and let $\infty$ be a point not in $Y$. The **one-point compactification of the Hewitt condensation over the Bernstein cone** is the [one-point compactification](../../operators/one-point-compactification.md) $X = Y \cup \{\infty\}$.

## Description

This space is [strongly connected](strongly-connected.md), [injectively path connected](injectively-path-connected.md), and [locally connected](locally-connected.md). From its construction as a one-point compactification of a T₁, non-locally-path-connected space, it is compact, T₁, paracompact, countably metacompact, and not locally path connected (hence not locally injectively path connected); being compact, nontrivial, and strongly connected, it is not Hausdorff. Being nontrivial and injectively path connected, it is path connected, connected, and neither biconnected, scattered, nor totally path disconnected.
