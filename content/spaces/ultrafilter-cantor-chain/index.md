---
name: Ultrafilter Cantor chain
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterCantorChain
  module: TopologyByExample.Spaces.ParacompactCantorChains
forms:
  subject: the ultrafilter Cantor chain
---
## Definition

Fix a free ultrafilter $\mathcal{F}$ on $\mathbb{N}$, and let $C = \{0, 1\}^\mathbb{N}$ be the Cantor space with the product topology. Form the disjoint union
$$X = \{\infty\} \sqcup \mathbb{N} \sqcup (\mathbb{N} \times C),$$
writing $\ell_{m, c}$ for $(m, c) \in \mathbb{N} \times C$. A subset $U \subseteq X$ is open if and only if:

1. if $U \cap \mathbb{N}$ is nonempty, then $U \cap \mathbb{N} \in \mathcal{F}$;
2. if $\infty \in U$, then $\mathbb{N} \setminus U$ is finite;
3. for every $m \in \mathbb{N}$, the set $\{c \in C : \ell_{m, c} \in U\}$ is open in $C$;
4. for every $c \in C$ with $\ell_{0, c} \in U$, we have $U \cap \mathbb{N} \in \mathcal{F}$ and there is an open neighbourhood $W \subseteq C$ of $c$ such that $\ell_{1, c'} \in U$ for every $c' \in W \setminus \{c\}$; and
5. for every $n \in \mathbb{N}$ and every $c \in C$ with $\ell_{2n+2, c} \in U$, there is an open neighbourhood $W \subseteq C$ of $c$ such that $\ell_{2n+1, c'} \in U$ and $\ell_{2n+3, c'} \in U$ for every $c' \in W \setminus \{c\}$.

This family contains $\emptyset$ and $X$ and is closed under arbitrary unions and finite intersections, defining the **ultrafilter Cantor chain**. Write $T_* = \{\infty\} \cup \mathbb{N} \cup \{\ell_{0, c}, \ell_{1, c} : c \in C\}$, $O_n = \{\ell_{2n+1, c} : c \in C\}$, and $S_n = \{\ell_{2n+1, c}, \ell_{2n+2, c}, \ell_{2n+3, c} : c \in C\}$ for each $n \in \mathbb{N}$. Each of $\mathbb{N}$, $\{\infty\} \cup \mathbb{N}$, $T_*$, $O_n$, and $S_n$ is open in $X$, and for every $m \in \mathbb{N}$ the map $c \mapsto \ell_{m, c}$ from $C$ to $X$ is continuous.

## Description

The ultrafilter Cantor chain is [not compact](compact.md), [paracompact](paracompact.md), [strongly connected](strongly-connected.md), [biconnected](biconnected.md), and [dispersion-free](has-dispersion-point.md).

Because it is not compact (hence infinite), biconnected, and dispersion-free, it is T₁ (by the theorem that [non-T₁ dispersion-free biconnected spaces are finite](../../theorems/not-t1-biconnected-not-dispersion-implies-finite.md)) and therefore [totally path disconnected](../../theorems/t1-biconnected-implies-totally-path-disconnected.md). Because it is paracompact and not compact, it is not locally connected (since a [T₁ locally connected biconnected space is hyperconnected](../../theorems/t1-locally-connected-biconnected-implies-hyperconnected.md), and every paracompact hyperconnected space is compact) and not Hausdorff (since [paracompact Hausdorff spaces are normal](../../theorems/paracompact-t2-implies-normal.md), and [normal strongly connected spaces are ultraconnected](../../theorems/normal-strongly-connected-implies-ultraconnected.md)).
