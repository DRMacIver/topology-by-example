---
name: Right-order real extension of the complete arc space over Rudin's Dowker space
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.RayExtensionRudinArc.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.RayExtensionRudinArc.nontrivial
lean:
  type: TopologyByExample.RayExtensionRudinArc
  module: TopologyByExample.Spaces.RayExtensionRudinArc
forms:
  subject: the right-order real extension of the complete arc space over Rudin's Dowker space
---
## Definition

Let $X$ be the [complete arc space over Rudin's Dowker space](../rudin-arc-space/index.md), and let $\mathbb{R}$ carry the right-order topology, whose open sets are $\emptyset$, $\mathbb{R}$, and the open rays $(a, \infty)$ for $a \in \mathbb{R}$. The underlying set of the **right-order real extension of the complete arc space over Rudin's Dowker space** is the disjoint union $Y = X \sqcup \mathbb{R}$. Write $\iota_1 : X \to Y$ and $\iota_2 : \mathbb{R} \to Y$ for the canonical inclusions, and for $a \in \mathbb{R}$ set
$$
R_a = \iota_1(X) \cup \iota_2((a, \infty)).
$$

A subset $W \subseteq Y$ is open if and only if $\iota_1^{-1}(W)$ is open in $X$, $\iota_2^{-1}(W)$ is open in the right-order topology on $\mathbb{R}$, and whenever $\iota_2^{-1}(W)$ is nonempty one has $\iota_1(X) \subseteq W$. Equivalently, the open subsets of $Y$ are the sets $\iota_1(U)$ for $U \subseteq X$ open, the rays $R_a$ for $a \in \mathbb{R}$, and $Y$ itself.

These sets form a topology on $Y$: $\emptyset = \iota_1(\emptyset)$ and $Y$ satisfy the conditions immediately; arbitrary unions preserve all three conditions because the right-order topology on $\mathbb{R}$ is closed under unions and any union meeting $\iota_2(\mathbb{R})$ contains $\iota_1(X)$; and finite intersections preserve all three conditions because $\iota_1^{-1}$ and $\iota_2^{-1}$ preserve intersections and an intersection meeting $\iota_2(\mathbb{R})$ comes from two sets each containing $\iota_1(X)$. The map $\iota_1 : X \to Y$ is an open embedding, and the map $\iota_2 : \mathbb{R} \to Y$ is continuous from the right-order topology.

## Description

The right-order real extension of the complete arc space over Rudin's Dowker space is [T₀](t0.md), [ultraconnected](ultraconnected.md), and [locally injectively path connected](locally-injectively-path-connected.md), while it is [not completely normal](completely-normal.md) and [not countably metacompact](countably-metacompact.md). Because it is ultraconnected, it is normal (since [ultraconnected spaces are normal](../../theorems/ultraconnected-implies-normal.md)), strongly connected (since [ultraconnected spaces are strongly connected](../../theorems/ultraconnected-implies-strongly-connected.md)), path connected (since [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md)), and injectively path connected (since [ultraconnected locally injectively path connected spaces are injectively path connected](../../theorems/ultraconnected-locally-injectively-path-connected-implies-injectively-path-connected.md)). Being both T₀ and ultraconnected with at least two points, it is not R₀ (since [an ultraconnected R₀ space is indiscrete](../../theorems/ultraconnected-r0-implies-indiscrete.md)) and hence not T₁ (since [T₁ spaces are R₀](../../theorems/t1-implies-r0.md)). Because it is locally injectively path connected, connected, and has at least two points, it is neither biconnected (since [locally injectively path connected biconnected spaces are discrete](../../theorems/biconnected-locally-injectively-path-connected-implies-discrete.md) and [connected totally disconnected spaces have at most one point](../../theorems/connected-totally-disconnected-implies-subsingleton.md)) nor scattered (since [locally injectively path connected scattered spaces are discrete](../../theorems/locally-injectively-path-connected-scattered-implies-discrete.md)).
