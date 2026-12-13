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
