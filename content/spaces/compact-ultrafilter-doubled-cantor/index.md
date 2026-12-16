---
name: Compactified ultrafilter space with a doubled Cantor set
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactUltrafilterDoubledCantor
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
forms:
  subject: the compactified ultrafilter space with a doubled Cantor set
---
## Definition

Fix a free ultrafilter $\mathcal{F}$ on $\mathbb{N}$, and let $C = \{0, 1\}^{\mathbb{N}}$ be the Cantor space with the product topology. Form the disjoint union
$$X = \{\infty\} \sqcup \mathbb{N} \sqcup C_{\mathrm{base}} \sqcup C_{\mathrm{dup}},$$
writing $b(c)$ for $c \in C_{\mathrm{base}}$ and $d(c)$ for $c \in C_{\mathrm{dup}}$. A subset $U \subseteq X$ is open if and only if:

1. if $U \cap \mathbb{N}$ is nonempty, then $U \cap \mathbb{N} \in \mathcal{F}$;
2. if $\infty \in U$, then $\mathbb{N} \setminus U$ is finite;
3. $b^{-1}(U)$ is open in $C$; and
4. for every $c \in C$ with $d(c) \in U$, there is an open neighbourhood $W \subseteq C$ of $c$ such that $d(W) \subseteq U$, $b(W \setminus \{c\}) \subseteq U$, and $U \cap \mathbb{N} \in \mathcal{F}$.

This family contains $\emptyset$ and $X$ and is closed under arbitrary unions and finite intersections, defining the **compactified ultrafilter space with a doubled Cantor set**.

## Description

This space is [compact](compact.md), [strongly connected](strongly-connected.md), [not locally connected](locally-connected.md), [biconnected](biconnected.md), and [dispersion-free](has-dispersion-point.md).

Because it is biconnected, dispersion-free, and not locally connected (hence infinite), it is T₁ and totally path disconnected; because it is compact, nontrivial, and biconnected, it is not Hausdorff. Being compact, it is paracompact and countably metacompact.
