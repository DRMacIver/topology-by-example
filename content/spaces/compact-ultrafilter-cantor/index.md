---
name: Compactified ultrafilter Cantor-fibre space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactUltrafilterCantor
  module: TopologyByExample.Spaces.CompactCantorBiconnected
forms:
  subject: the compactified ultrafilter Cantor-fibre space
---
## Definition

Fix a free ultrafilter $\mathcal{F}$ on $\mathbb{N}$. Let $C = \{0, 1\}^{\mathbb{N}}$ be the Cantor space with the product topology, and let $g : C \to I$ be the binary expansion map
$$g(c) = \sum_{n=0}^{\infty} c(n)\,2^{-(n+1)},$$
which is continuous and surjective onto $I = [0, 1]$ with $g(c_{\bot}) = 0$ at $c_{\bot} = (0, 0, \dots)$ and $g^{-1}(\{1\}) = \{c_{\top}\}$ at $c_{\top} = (1, 1, \dots)$. Equip $Y = C \times C$ with the topology $\tau$ in which $V \subseteq Y$ is open if and only if for every $(x, y) \in V$ there exist open neighbourhoods $A \subseteq C$ of $x$, $B \subseteq C$ of $y$, and $J \subseteq \mathbb{R}$ of $g(y)$ such that
$$(\{x\} \times B) \cup \bigl((A \setminus \{x\}) \times g^{-1}(J)\bigr) \subseteq V.$$

Form the disjoint union
$$X = \{\infty\} \sqcup \mathbb{N} \sqcup Y,$$
writing $\iota : Y \to X$ for the inclusion of $Y$. A subset $U \subseteq X$ is open if and only if:

1. if $U \cap \mathbb{N}$ is nonempty, then $U \cap \mathbb{N} \in \mathcal{F}$;
2. if $\infty \in U$, then $\mathbb{N} \setminus U$ is finite;
3. $\iota^{-1}(U)$ is open in $(Y, \tau)$; and
4. for every $x \in C$ with $\iota(x, c_{\top}) \in U$, we have $U \cap \mathbb{N} \in \mathcal{F}$.

This family contains $\emptyset$ and $X$, is closed under arbitrary unions because each condition is upward closed, and is closed under finite intersections because $\mathcal{F}$ is closed under finite intersections, finite unions of finite sets are finite, and $\tau$ is a topology. This defines the **compactified ultrafilter Cantor-fibre space**.

## Description

This space is [compact](compact.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [not strongly connected](strongly-connected.md).

Because it is compact, biconnected, dispersion-free, and not strongly connected, it is [not normal](../../theorems/compact-normal-biconnected-implies-strongly-connected.md), hence T₁ (since [non-T₁ dispersion-free biconnected spaces are completely normal](../../theorems/not-t1-biconnected-not-dispersion-implies-completely-normal.md)), and therefore [totally path disconnected](../../theorems/t1-biconnected-implies-totally-path-disconnected.md) and not path connected. It is also [not Hausdorff](../../theorems/compact-t2-biconnected-implies-subsingleton.md), [not locally connected](../../theorems/biconnected-locally-connected-implies-strongly-connected.md), and [not scattered](../../theorems/compact-connected-scattered-implies-strongly-connected.md). Being compact, it is [paracompact](../../theorems/compact-implies-paracompact.md) and countably metacompact.
