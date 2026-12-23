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

Covering dimension assigns a dimension to a topological space through the overlaps of refinements of finite open covers. Finite dimension is one of the conditions that [characterise the subspaces of Euclidean spaces](../theorems/euclidean-embeddability-characterisation.md) among second countable metrizable spaces. Every [normal finite-dimensional space is weakly infinite-dimensional](../theorems/normal-finite-dimensional-implies-weakly-infinite-dimensional.md). The [Hilbert cube](../spaces/hilbert-cube/index.md) is not finite-dimensional.
