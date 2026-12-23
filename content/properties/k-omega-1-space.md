---
name: '$k_{\omega,1}$-space'
role: secondary
cross_ids:
  pi-base: P000098
lean: TopologyByExample.CompactTests.KOmega false X
lean_invariant: TopologyByExample.CompactTests.omega_iff
forms:
  adjective: '$k_{\omega,1}$-space'
  predicate: 'is a $k_{\omega,1}$-space'
  negation: 'is not a $k_{\omega,1}$-space'
  plural: 'are $k_{\omega,1}$-spaces'
  plural_negation: 'are not $k_{\omega,1}$-spaces'
---
## Definition

A space $X$ is a **$k_{\omega,1}$-space** if it is the union of an
increasing sequence $K_0\subseteq K_1\subseteq\cdots$ of
[compact](compact.md) subspaces such that a subset $A$ of $X$
is closed whenever $A\cap K_n$ is closed in $K_n$ for every $n$.

## Motivation

A $k_{\omega,1}$-space is determined by an increasing sequence of compact subspaces. It is both a [$k_1$-space](../theorems/k-omega-1-space-implies-k1-space.md) and [σ-compact](../theorems/k-omega-1-space-implies-sigma-compact.md), and is even [hemicompact](../theorems/k-omega-1-space-implies-hemicompact.md). Every [compact](../theorems/compact-implies-k-omega-1-space.md) space is an example, so no separation is implied. Requiring the compact pieces to be Hausdorff gives the [$k_{\omega,3}$-spaces](../theorems/k-omega-3-space-implies-k-omega-1-space.md). The [rationals](../spaces/rationals/index.md) are a σ-compact $k_1$-space, but are not a $k_{\omega,1}$-space.
