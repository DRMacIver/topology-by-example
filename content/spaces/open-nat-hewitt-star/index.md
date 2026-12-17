---
name: Open-natural extension of the Hewitt star condensation over the doubled-sequence circle
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.OpenNatHewittStar.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.OpenNatHewittStar.nontrivial
lean:
  type: TopologyByExample.OpenNatHewittStar
  module: TopologyByExample.Spaces.OpenNatHewittStar
forms:
  subject: the open-natural extension of the Hewitt star condensation over the doubled-sequence circle
---
## Definition

Let $B$ be the [Hewitt star condensation over the doubled-sequence circle](../hewitt-star-doubled-circle/index.md), and let $\mathbb{N} = \{0, 1, 2, \dots\}$ carry the left-order topology, whose nonempty open sets are $\mathbb{N}$ and the initial segments $\{0, 1, \dots, n\}$ for $n \in \mathbb{N}$. The underlying set of the **open-natural extension of the Hewitt star condensation over the doubled-sequence circle** is the disjoint union $Y = B \sqcup \mathbb{N}$. Write $\iota_1 : B \to Y$ and $\iota_2 : \mathbb{N} \to Y$ for the canonical inclusions, and for $n \in \mathbb{N}$ set
$$
U_n = \iota_1(B) \cup \iota_2(\{0, 1, \dots, n\}).
$$

A subset $W \subseteq Y$ is open if and only if $\iota_1^{-1}(W)$ is open in $B$, $\iota_2^{-1}(W)$ is downward closed in $\mathbb{N}$ (meaning $m \le n$ and $\iota_2(n) \in W$ imply $\iota_2(m) \in W$), and whenever $\iota_2^{-1}(W)$ is nonempty one has $\iota_1(B) \subseteq W$. Equivalently, the open subsets of $Y$ are the sets $\iota_1(U)$ for $U \subseteq B$ open, the sets $U_n$ for $n \in \mathbb{N}$, and $Y$ itself.

These sets form a topology on $Y$: $\emptyset = \iota_1(\emptyset)$ and $Y$ satisfy the conditions immediately; arbitrary unions preserve all three conditions because downward-closed subsets of $\mathbb{N}$ are closed under unions and any union meeting $\iota_2(\mathbb{N})$ contains $\iota_1(B)$; and finite intersections preserve all three conditions because $\iota_1^{-1}$ and $\iota_2^{-1}$ preserve intersections and an intersection meeting $\iota_2(\mathbb{N})$ comes from two sets each containing $\iota_1(B)$. The map $\iota_1 : B \to Y$ is an open embedding.

## Description

The open-natural extension of the Hewitt star condensation over the doubled-sequence circle is [T₀](t0.md), [ultraconnected](ultraconnected.md), [injectively path connected](injectively-path-connected.md), and [locally path connected](locally-path-connected.md), while it is [not completely normal](completely-normal.md), [not locally injectively path connected](locally-injectively-path-connected.md), and [not countably metacompact](countably-metacompact.md). Because it is ultraconnected, it is normal (since [ultraconnected spaces are normal](../../theorems/ultraconnected-implies-normal.md)), strongly connected (since [ultraconnected spaces are strongly connected](../../theorems/ultraconnected-implies-strongly-connected.md)), and path connected (since [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md)). Being T₀ and ultraconnected with at least two points, it is not R₀ (since [an ultraconnected R₀ space is indiscrete](../../theorems/ultraconnected-r0-implies-indiscrete.md)) and hence not T₁ (since [T₁ spaces are R₀](../../theorems/t1-implies-r0.md)). Being injectively path connected with at least two points, it is neither biconnected (since [injectively path connected biconnected spaces have at most one point](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md)) nor scattered (since [injectively path connected scattered spaces have at most one point](../../theorems/injectively-path-connected-scattered-implies-subsingleton.md)).
