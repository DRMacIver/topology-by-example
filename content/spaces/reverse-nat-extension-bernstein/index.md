---
name: Reverse-natural extension of Bernstein's connected set
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ReverseNatExtensionBernstein.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.ReverseNatExtensionBernstein.nontrivial
lean:
  type: TopologyByExample.ReverseNatExtensionBernstein
  module: TopologyByExample.Spaces.ReverseNatExtensionBernstein
forms:
  subject: the reverse-natural extension of Bernstein's connected set
---
## Definition

Let $X = A \subseteq \mathbb{R}^2$ be [Bernstein's connected set](../bernstein-connected-set/index.md), and let $\mathbb{N} = \{0, 1, 2, \dots\}$ carry the left-order topology, whose nonempty open sets are $\mathbb{N}$ and the initial segments $\{0, 1, \dots, n\}$ for $n \in \mathbb{N}$. The underlying set of the **reverse-natural extension of Bernstein's connected set** is the disjoint union $Y = X \sqcup \mathbb{N}$. Write $\iota_1 : X \to Y$ and $\iota_2 : \mathbb{N} \to Y$ for the canonical inclusions, and for $n \in \mathbb{N}$ set
$$
U_n = \iota_1(X) \cup \iota_2(\{0, 1, \dots, n\}).
$$

A subset $W \subseteq Y$ is open if and only if $\iota_1^{-1}(W)$ is open in $X$, $\iota_2^{-1}(W)$ is downward closed in $\mathbb{N}$ (meaning $m \le n$ and $\iota_2(n) \in W$ imply $\iota_2(m) \in W$), and whenever $\iota_2^{-1}(W)$ is nonempty one has $\iota_1(X) \subseteq W$. Equivalently, the open subsets of $Y$ are the sets $\iota_1(U)$ for $U \subseteq X$ open, the sets $U_n$ for $n \in \mathbb{N}$, and $Y$ itself.

These sets form a topology on $Y$: $\emptyset = \iota_1(\emptyset)$ and $Y$ satisfy the conditions immediately; arbitrary unions preserve all three conditions because downward-closed subsets of $\mathbb{N}$ are closed under unions and any union meeting $\iota_2(\mathbb{N})$ contains $\iota_1(X)$; and finite intersections preserve all three conditions because $\iota_1^{-1}$ and $\iota_2^{-1}$ preserve intersections and an intersection meeting $\iota_2(\mathbb{N})$ comes from two sets each containing $\iota_1(X)$. The map $\iota_1 : X \to Y$ is an open embedding.

## Description

The reverse-natural extension of Bernstein's connected set is [T₀](t0.md), [ultraconnected](ultraconnected.md), [completely normal](completely-normal.md), and [locally connected](locally-connected.md), while it is [not injectively path connected](injectively-path-connected.md), [not locally path connected](locally-path-connected.md), [not biconnected](biconnected.md), [not scattered](scattered.md), and [not countably metacompact](countably-metacompact.md). Because it is ultraconnected, it is normal (since [ultraconnected spaces are normal](../../theorems/ultraconnected-implies-normal.md)), strongly connected (since [ultraconnected spaces are strongly connected](../../theorems/ultraconnected-implies-strongly-connected.md)), and path connected (since [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md)). Being both T₀ and ultraconnected with at least two points, it is not R₀ (since [an ultraconnected R₀ space is indiscrete](../../theorems/ultraconnected-r0-implies-indiscrete.md)) and hence not T₁ (since [T₁ spaces are R₀](../../theorems/t1-implies-r0.md)).
