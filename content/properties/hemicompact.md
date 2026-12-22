---
name: Hemicompact
role: secondary
cross_ids:
  pi-base: P000111
lean: TopologyByExample.CompactTests.Hemicompact X
lean_invariant: TopologyByExample.CompactTests.hemi_iff
forms:
  adjective: 'hemicompact'
  predicate: 'is hemicompact'
  negation: 'is not hemicompact'
  plural: 'are hemicompact'
  plural_negation: 'are not hemicompact'
---
## Definition

A space $X$ is **hemicompact** if there is a sequence $(K_n)_{n\in\mathbb N}$
of [compact](compact.md) subsets such that every compact subset of $X$ lies
in some $K_n$. These sets cover $X$ since singletons are compact.

## Motivation

Hemicompactness strengthens [σ-compactness](../theorems/hemicompact-implies-sigma-compact.md)
by requiring the countable family of compact sets to absorb every compact
subset, not merely every point. Its main role is in function-space theory: for
a [Tychonoff](completely-regular.md) space $X$, the space $C_k(X)$ of
continuous real-valued functions with the compact-open topology is
[first countable](first-countable.md) (and indeed [metrizable](metrizable.md))
if and only if $X$ is hemicompact. In the hierarchy of $k$-cover selection
principles, hemicompactness is equivalent to being
[Markov k-Rothberger](../theorems/markov-k-rothberger-implies-hemicompact.md),
and for [first countable](first-countable.md) spaces it implies
[weak local compactness](../theorems/first-countable-hemicompact-implies-weakly-locally-compact.md).
