---
name: Integer chain of cofinite reals
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteRealChain
  module: TopologyByExample.Spaces.CofiniteChains
forms:
  subject: the integer chain of cofinite reals
---
## Definition

Form the disjoint union
$$X = \mathbb{Z} \sqcup (\mathbb{Z} \times \mathbb{R}),$$
writing $g_n$ for the gluing point $n \in \mathbb{Z}$ and $\ell_{n, r}$ for the link point $(n, r) \in \mathbb{Z} \times \mathbb{R}$. For each $n \in \mathbb{Z}$, set $I_n = \{\ell_{n, r} : r \in \mathbb{R}\}$ and $L_n = \{g_n, g_{n+1}\} \cup I_n$.

A subset $U \subseteq X$ is open if and only if:

1. whenever $U \cap I_n$ is nonempty, $I_n \setminus U$ is finite; and
2. for every $n \in \mathbb{Z}$ with $g_n \in U$, both $I_{n-1} \setminus U$ and $I_n \setminus U$ are finite.

This family contains $\emptyset$ and $X$ and is closed under arbitrary unions and finite intersections, defining the **integer chain of cofinite reals**. Each link $L_n$ carries the cofinite topology on a set of cardinality $\mathfrak{c}$, and consecutive links $L_{n-1}$ and $L_n$ meet at $g_n$.

## Description

The integer chain of cofinite reals is [T₁](t1.md), [not compact](compact.md), [paracompact](paracompact.md), [strongly connected](strongly-connected.md), [injectively path connected](injectively-path-connected.md), and [locally injectively path connected](locally-injectively-path-connected.md). Because it is paracompact and strongly connected without being compact, it is not Hausdorff; because it is nontrivial and injectively path connected, it is path connected, locally path connected, locally connected, and neither biconnected, scattered, nor totally path disconnected.
