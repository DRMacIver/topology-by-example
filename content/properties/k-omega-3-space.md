---
name: '$k_{\omega,3}$-space'
role: secondary
cross_ids:
  pi-base: P000092
lean: TopologyByExample.CompactTests.KOmega true X
lean_invariant: TopologyByExample.CompactTests.omega_iff
forms:
  adjective: '$k_{\omega,3}$-space'
  predicate: 'is a $k_{\omega,3}$-space'
  negation: 'is not a $k_{\omega,3}$-space'
  plural: 'are $k_{\omega,3}$-spaces'
  plural_negation: 'are not $k_{\omega,3}$-spaces'
---
## Definition

A space $X$ is a **$k_{\omega,3}$-space** if it is the union of an
increasing sequence $K_0\subseteq K_1\subseteq\cdots$ of
[compact](compact.md) [Hausdorff](t2.md) subspaces such that a subset $A$ of $X$
is closed whenever $A\cap K_n$ is closed in $K_n$ for every $n$.

## Motivation

A $k_{\omega,3}$-space is determined by an increasing sequence of compact Hausdorff subspaces. Such spaces arise when a space is built in countably many stages, each of them compact, and the topology remains well behaved in the limit: every $k_{\omega,3}$-space is [normal and Hausdorff](../theorems/k-omega-3-space-implies-normal-hausdorff.md). They need not be locally compact. The [Arens space](../spaces/arens-space/index.md) and the [countable bouquet of circles](../spaces/countable-bouquet-of-circles/index.md) are examples.
