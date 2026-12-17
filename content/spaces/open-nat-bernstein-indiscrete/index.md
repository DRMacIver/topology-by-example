---
name: Open-natural extension of Bernstein's connected set times the two-point indiscrete space
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.OpenNatBernsteinIndiscrete.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.OpenNatBernsteinIndiscrete.nontrivial
lean:
  type: TopologyByExample.OpenNatBernsteinIndiscrete
  module: TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
forms:
  subject: the open-natural extension of Bernstein's connected set times the two-point indiscrete space
---
## Definition

Let $A \subseteq \mathbb{R}^2$ be [Bernstein's connected set](../bernstein-connected-set/index.md), let $P$ be the [two-point indiscrete space](../indiscrete-pair/index.md), and set $B = A \times P$ with the product topology. Let $\mathbb{N} = \{0, 1, 2, \dots\}$ carry the left-order topology, whose nonempty open sets are $\mathbb{N}$ and the initial segments $\{0, 1, \dots, n\}$ for $n \in \mathbb{N}$. The underlying set of the **open-natural extension of Bernstein's connected set times the two-point indiscrete space** is the disjoint union $Y = B \sqcup \mathbb{N}$. Write $\iota_1 : B \to Y$ and $\iota_2 : \mathbb{N} \to Y$ for the canonical inclusions, and for $n \in \mathbb{N}$ set
$$
U_n = \iota_1(B) \cup \iota_2(\{0, 1, \dots, n\}).
$$

A subset $W \subseteq Y$ is open if and only if $\iota_1^{-1}(W)$ is open in $B$, $\iota_2^{-1}(W)$ is downward closed in $\mathbb{N}$ (meaning $m \le n$ and $\iota_2(n) \in W$ imply $\iota_2(m) \in W$), and whenever $\iota_2^{-1}(W)$ is nonempty one has $\iota_1(B) \subseteq W$. Equivalently, the open subsets of $Y$ are the sets $\iota_1(U)$ for $U \subseteq B$ open, the sets $U_n$ for $n \in \mathbb{N}$, and $Y$ itself.

These sets form a topology on $Y$: $\emptyset = \iota_1(\emptyset)$ and $Y$ satisfy the conditions immediately; arbitrary unions preserve all three conditions because downward-closed subsets of $\mathbb{N}$ are closed under unions and any union meeting $\iota_2(\mathbb{N})$ contains $\iota_1(B)$; and finite intersections preserve all three conditions because $\iota_1^{-1}$ and $\iota_2^{-1}$ preserve intersections and an intersection meeting $\iota_2(\mathbb{N})$ comes from two sets each containing $\iota_1(B)$. The map $\iota_1 : B \to Y$ is an open embedding.

## Description

The open-natural extension of Bernstein's connected set times the two-point indiscrete space is [not T₀](t0.md), [ultraconnected](ultraconnected.md), [completely normal](completely-normal.md), and [locally connected](locally-connected.md), while it is [not injectively path connected](injectively-path-connected.md), [not locally path connected](locally-path-connected.md), [not biconnected](biconnected.md), and [not countably metacompact](countably-metacompact.md). Because it is ultraconnected, it is normal (since [ultraconnected spaces are normal](../../theorems/ultraconnected-implies-normal.md)), strongly connected (since [ultraconnected spaces are strongly connected](../../theorems/ultraconnected-implies-strongly-connected.md)), and path connected (since [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md)). Being not T₀, it is not scattered (since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md)).
