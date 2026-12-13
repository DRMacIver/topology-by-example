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
