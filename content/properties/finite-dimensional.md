---
name: Finite-dimensional
aliases: [finite covering dimension]
role: secondary
lean: TopologyByExample.FiniteDimensionalSpace X
lean_invariant: TopologyByExample.Homeomorph.finiteDimensionalSpace_iff
forms:
  adjective: finite-dimensional
  predicate: is finite-dimensional
  negation: is not finite-dimensional
  plural: are finite-dimensional
  plural_negation: are not finite-dimensional
---
## Definition

A space $X$ is **finite-dimensional** if there exists a natural number $n$ such
that $X$ has covering dimension at most $n$: every finite open cover
$(U_i)_{i < m}$ of $X$ admits an open shrinking $(V_i)_{i < m}$ covering $X$
such that every point lies in at most $n + 1$ of the sets $V_i$.

## Motivation

Covering dimension is the standard topological notion of dimension, agreeing with the usual dimension on Euclidean spaces and manifolds while making sense for arbitrary topological spaces. Finite-dimensionality is the central hypothesis of the Menger–Nöbeling embedding theorem, which states that a separable metrizable space is [embeddable in a Euclidean space](embeddable-in-euclidean-space.md) if and only if it is finite-dimensional. It sits above [strongly zero-dimensional](strongly-zero-dimensional.md) and [at most one-dimensional](dim-at-most-one.md) spaces, and below infinite-dimensional notions such as [countable-dimensional](countable-dimensional.md) and [weakly infinite-dimensional](weakly-infinite-dimensional.md) spaces.
