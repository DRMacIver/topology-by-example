---
name: Compactified free ultrafilter topology on ℕ
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactUltrafilterTopology
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
forms:
  subject: the compactified free ultrafilter topology on ℕ
---
## Definition

Fix a free ultrafilter $\mathcal{F}$ on $\mathbb{N}$, and let $X = \mathbb{N} \cup \{\infty\}$ with $\infty \notin \mathbb{N}$. A subset $U \subseteq X$ is open if and only if either $U = \emptyset$, or:

1. $U \cap \mathbb{N} \in \mathcal{F}$; and
2. if $\infty \in U$, then $\mathbb{N} \setminus U$ is finite.

This family contains $\emptyset$ and $X$. It is closed under finite intersections because $\mathcal{F}$ is closed under finite intersections and finite unions of finite sets are finite, and closed under arbitrary unions because $\mathcal{F}$ is upward closed and subsets of finite sets are finite. This defines the **compactified free ultrafilter topology on $\mathbb{N}$**.

## Description

The compactified free ultrafilter topology on $\mathbb{N}$ is [countable](countable.md), [compact](compact.md), [locally connected](locally-connected.md), [totally path disconnected](totally-path-disconnected.md), [biconnected](biconnected.md), and [dispersion-free](has-dispersion-point.md).

Because it is totally path disconnected, it is T₁ (since [totally path disconnected spaces are T₁](../../theorems/totally-path-disconnected-implies-t1.md)) and not path connected. Because it is T₁, locally connected, and biconnected, it is hyperconnected (by [T₁ locally connected biconnected spaces are hyperconnected](../../theorems/t1-locally-connected-biconnected-implies-hyperconnected.md)), hence strongly connected, connected, and not Hausdorff. Being compact, it is paracompact and countably metacompact.
