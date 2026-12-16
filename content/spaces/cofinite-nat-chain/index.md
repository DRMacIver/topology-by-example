---
name: Integer chain of cofinite naturals
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteNatChain
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
forms:
  subject: the integer chain of cofinite naturals
---
## Definition

Form the disjoint union
$$X = \mathbb{Z} \sqcup (\mathbb{Z} \times \mathbb{N}),$$
writing $g_n$ for the gluing point $n \in \mathbb{Z}$ and $\ell_{n, k}$ for the link point $(n, k) \in \mathbb{Z} \times \mathbb{N}$. For each $n \in \mathbb{Z}$, the $n$-th *link* is $L_n = \{g_n, g_{n+1}\} \cup \{\ell_{n, k} : k \in \mathbb{N}\}$, and its interior is $I_n = \{\ell_{n, k} : k \in \mathbb{N}\}$.

A subset $U \subseteq X$ is open if and only if:

1. whenever $U \cap I_n$ is nonempty, $I_n \setminus U$ is finite; and
2. for every $n \in \mathbb{Z}$ with $g_n \in U$, both $I_{n-1} \setminus U$ and $I_n \setminus U$ are finite.

This family contains $\emptyset$ and $X$ and is closed under arbitrary unions and finite intersections, so it defines a topology on $X$: the **integer chain of cofinite naturals**. Each link $L_n$ carries the cofinite topology on a countably infinite set, and adjacent links $L_{n-1}$ and $L_n$ meet at the single gluing point $g_n$.

## Description

The integer chain of cofinite naturals is [countable](countable.md), [not compact](compact.md), [paracompact](paracompact.md), [strongly connected](strongly-connected.md), [locally connected](locally-connected.md), and [totally path disconnected](totally-path-disconnected.md). Because it is totally path disconnected, it is T₁ (since [totally path disconnected spaces are T₁](../../theorems/totally-path-disconnected-implies-t1.md)) and T₀. Because it is paracompact and strongly connected without being compact, it is not Hausdorff and not biconnected (since a [T₁ locally connected biconnected space is hyperconnected](../../theorems/t1-locally-connected-biconnected-implies-hyperconnected.md), and every paracompact hyperconnected space is compact).
