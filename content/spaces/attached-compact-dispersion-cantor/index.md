---
name: Compactified Cantor-fibre dispersion space with an attached open point
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedCompactDispersionCantor
  module: TopologyByExample.Spaces.CompactCantorBiconnected
forms:
  subject: the compactified Cantor-fibre dispersion space with an attached open point
---
## Definition

Let $K$ be the [compactified Cantor-fibre dispersion space](../compact-dispersion-cantor/index.md) with dispersion point $p$, and let $S = \{0, 1\}$ be the [Sierpiński space](../sierpinski-space/index.md) with open sets $\emptyset$, $\{1\}$, and $\{0, 1\}$. The **compactified Cantor-fibre dispersion space with an attached open point** is the subspace
$$A = (K \times \{0\}) \cup \{(p, 1)\} \subseteq K \times S,$$
equipped with the subspace topology inherited from $K \times S$.

Write $K_0 = K \times \{0\}$ for the *base copy* of $K$, $p_0 = (p, 0)$ for the *base apex*, and $p_1 = (p, 1)$ for the *attached point*. Because $\{1\}$ is open in $S$, the singleton $\{p_1\} = A \cap (K \times \{1\})$ is open in $A$, and its complement $K_0$ is closed in $A$ and homeomorphic to $K$ via the embedding $\iota(x) = (x, 0)$. Because $\{0, 1\}$ is the only open set in $S$ containing $0$, every open neighbourhood of $p_0$ in $A$ contains $p_1$. The first-coordinate projection $r : A \to K$, $r(x, i) = x$, is a continuous retraction satisfying $r \circ \iota = \operatorname{id}_K$.

## Description

This space is [compact](compact.md), [T₀](t0.md), [not T₁](t1.md), [has a dispersion point](has-dispersion-point.md) at $p_0$, and is [not strongly connected](strongly-connected.md).

Because it has a dispersion point, it is [biconnected](../../theorems/dispersion-point-implies-biconnected.md) and connected. Since it is biconnected and not strongly connected, it is [not path connected](../../theorems/biconnected-path-connected-implies-strongly-connected.md) and [not locally connected](../../theorems/biconnected-locally-connected-implies-strongly-connected.md); since it is compact as well, it is [not normal](../../theorems/compact-normal-biconnected-implies-strongly-connected.md), [not scattered](../../theorems/compact-connected-scattered-implies-strongly-connected.md), [paracompact](../../theorems/compact-implies-paracompact.md), and countably metacompact. Being not T₁, it is [not totally path disconnected](../../theorems/totally-path-disconnected-implies-t1.md).
