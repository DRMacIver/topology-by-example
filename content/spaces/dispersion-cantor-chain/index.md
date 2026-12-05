---
name: Dispersion Cantor chain
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DispersionCantorChain
  module: TopologyByExample.Spaces.ParacompactCantorChains
forms:
  subject: the dispersion Cantor chain
---
## Definition

Let $C = \{0, 1\}^\mathbb{N}$ be the Cantor space with the product topology. Form the disjoint union
$$X = \{p\} \sqcup (\mathbb{N} \times C),$$
writing $\ell_{m, c}$ for $(m, c) \in \mathbb{N} \times C$. A subset $U \subseteq X$ is open if and only if:

1. for every $m \in \mathbb{N}$, the set $\{c \in C : \ell_{m, c} \in U\}$ is open in $C$;
2. if $p \in U$, then $\{c \in C : \ell_{0, c} \notin U\}$ is finite; and
3. for every $n \in \mathbb{N}$ and every $c \in C$ with $\ell_{2n+1, c} \in U$, there is an open neighbourhood $W \subseteq C$ of $c$ such that $\ell_{2n, c'} \in U$ and $\ell_{2n+2, c'} \in U$ for every $c' \in W \setminus \{c\}$.

This family contains $\emptyset$ and $X$ and is closed under arbitrary unions and finite intersections, defining the **dispersion Cantor chain**. For each $n \in \mathbb{N}$, write $E_n = \{\ell_{2n, c} : c \in C\}$ for the $n$-th even layer, $S_n = \{\ell_{2n, c}, \ell_{2n+1, c}, \ell_{2n+2, c} : c \in C\}$ for the open star around layer $2n + 1$, and $S_* = \{p\} \cup E_0$ for the open star around $p$. Each of $S_*$, $E_n$, and $S_n$ is open in $X$, and for every $m \in \mathbb{N}$ the map $c \mapsto \ell_{m, c}$ from $C$ to $X$ is continuous.

## Description

The dispersion Cantor chain is [T₁](t1.md), [not compact](compact.md), [paracompact](paracompact.md), [strongly connected](strongly-connected.md), and has $p$ as a [dispersion point](has-dispersion-point.md).

Because it has a dispersion point, it is biconnected, and being T₁ and biconnected it is [totally path disconnected](../../theorems/t1-biconnected-implies-totally-path-disconnected.md). Because it is paracompact and not compact, it is not locally connected (as a [T₁ locally connected biconnected space is hyperconnected](../../theorems/t1-locally-connected-biconnected-implies-hyperconnected.md), and every paracompact hyperconnected space is compact), not scattered (as a [paracompact scattered space with a dispersion point is compact](../../theorems/paracompact-scattered-dispersion-point-implies-compact.md)), and not Hausdorff (as [paracompact Hausdorff spaces are normal](../../theorems/paracompact-t2-implies-normal.md), and [normal strongly connected spaces are ultraconnected](../../theorems/normal-strongly-connected-implies-ultraconnected.md)).
