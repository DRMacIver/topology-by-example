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

A hemicompact space has a countable family of compact sets such that every compact set lies in one of them. The family controls all compact sets and not just all points, so the property is stronger than [σ-compactness](../theorems/hemicompact-implies-sigma-compact.md). The [rationals](../spaces/rationals/index.md) are σ-compact but not hemicompact. Hemicompactness is equivalent to the [Markov $k$-Rothberger](../theorems/hemicompact-implies-markov-k-rothberger.md) property, and a [first countable hemicompact](../theorems/first-countable-hemicompact-implies-weakly-locally-compact.md) space is weakly locally compact.
