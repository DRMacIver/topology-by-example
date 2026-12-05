---
name: Compactified Cantor-fibre dispersion space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactDispersionCantor
  module: TopologyByExample.Spaces.CompactCantorBiconnected
forms:
  subject: the compactified Cantor-fibre dispersion space
---
## Definition

Let $C = \{0, 1\}^{\mathbb{N}}$ be the Cantor space with the product topology, and let $g : C \to I$ be the binary expansion map
$$g(c) = \sum_{n=0}^{\infty} c(n)\,2^{-(n+1)},$$
which is continuous and surjective onto $I = [0, 1]$ with $g(c_{\bot}) = 0$ at $c_{\bot} = (0, 0, \dots)$ and $g^{-1}(\{1\}) = \{c_{\top}\}$ at $c_{\top} = (1, 1, \dots)$.

First equip $Y = C \times C$ with the topology $\tau$ in which a subset $U \subseteq Y$ is open if and only if for every $(x, y) \in U$ there exist open neighbourhoods $A \subseteq C$ of $x$, $B \subseteq C$ of $y$, and $J \subseteq \mathbb{R}$ of $g(y)$ such that
$$(\{x\} \times B) \cup \bigl((A \setminus \{x\}) \times g^{-1}(J)\bigr) \subseteq U.$$
This family contains $\emptyset$ and $Y$, is closed under arbitrary unions, and is closed under finite intersections by intersecting the respective neighbourhoods $A$, $B$, and $J$.

The **compactified Cantor-fibre dispersion space** $X$ is the quotient space $Y / \sim$ obtained by collapsing the top fibre $T = C \times \{c_{\top}\}$ to a single point $p$ (so $(x, y) \sim (x', y')$ if and only if $(x, y) = (x', y')$ or $y = y' = c_{\top}$). Write $q : Y \to X$ for the quotient map, $p = q(c_{\bot}, c_{\top})$ for the collapsed apex, and $h : X \to \mathbb{R}$ for the induced height map $h(q(x, y)) = g(y)$.

## Description

The compactified Cantor-fibre dispersion space is [compact](compact.md), [T₁](t1.md), [has a dispersion point](has-dispersion-point.md) at $p$, and is [not strongly connected](strongly-connected.md).

Because it has a dispersion point, it is [biconnected](../../theorems/dispersion-point-implies-biconnected.md) and connected. Since it is T₁ and biconnected, it is [totally path disconnected](../../theorems/t1-biconnected-implies-totally-path-disconnected.md) and not path connected. Because it is compact, biconnected, and not strongly connected, it is [not normal](../../theorems/compact-normal-biconnected-implies-strongly-connected.md), [not Hausdorff](../../theorems/compact-t2-biconnected-implies-subsingleton.md), [not locally connected](../../theorems/biconnected-locally-connected-implies-strongly-connected.md), and [not scattered](../../theorems/compact-connected-scattered-implies-strongly-connected.md). Being compact, it is [paracompact](../../theorems/compact-implies-paracompact.md) and countably metacompact.
