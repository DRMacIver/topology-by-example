---
name: One-point compactification of the Hewitt star condensation over the telophase space
aliases: []
construction:
  operator: one-point-compactification
  args: [hewitt-telophase]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OpcHewittTelophase.nontrivial}
lean:
  type: TopologyByExample.OpcHewittTelophase
  module: TopologyByExample.Spaces.OpcHewittCondensations
forms:
  subject: the one-point compactification of the Hewitt star condensation over the telophase space
---
## Definition

Let $Y$ be the [Hewitt star condensation over the telophase space](../hewitt-telophase/index.md), and let $\infty$ be a point not in $Y$. The **one-point compactification of the Hewitt star condensation over the telophase space** is the [one-point compactification](../../operators/one-point-compactification.md) $X = Y \cup \{\infty\}$.

## Description

This space is [strongly connected](strongly-connected.md), [locally injectively path connected](locally-injectively-path-connected.md), and [not injectively path connected](injectively-path-connected.md). From its construction as a one-point compactification of a T₁, non-Hausdorff space, it is compact, T₁, not Hausdorff, paracompact, and countably metacompact. Because it is strongly connected and locally injectively path connected, it is connected, locally path connected, locally connected, and path connected; being nontrivial and path connected, it is neither biconnected, scattered, nor totally path disconnected.
