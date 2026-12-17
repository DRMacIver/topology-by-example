---
name: One-point compactification of the Hewitt condensation over the comb space
aliases: []
construction:
  operator: one-point-compactification
  args: [hewitt-condensed-comb]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OpcHewittCondensedComb.nontrivial}
lean:
  type: TopologyByExample.OpcHewittCondensedComb
  module: TopologyByExample.Spaces.OpcHewittCondensations
forms:
  subject: the one-point compactification of the Hewitt condensation over the comb space
---
## Definition

Let $Y$ be the [Hewitt base condensation over the comb space](../hewitt-condensed-comb/index.md), and let $\infty$ be a point not in $Y$. The **one-point compactification of the Hewitt condensation over the comb space** is the [one-point compactification](../../operators/one-point-compactification.md) $X = Y \cup \{\infty\}$: a subset $W \subseteq X$ is open if and only if $W \cap Y$ is open in $Y$ and, whenever $\infty \in W$, the complement $Y \setminus W$ is closed and compact in $Y$.

## Description

This space is [strongly connected](strongly-connected.md) and [injectively path connected](injectively-path-connected.md). From its construction as a one-point compactification of a T₁, non-locally-connected space, it is compact, T₁, paracompact, countably metacompact, and not locally connected; being compact, nontrivial, and strongly connected, it is not Hausdorff. Being nontrivial and injectively path connected, it is path connected, connected, and neither biconnected, scattered, nor totally path disconnected.
