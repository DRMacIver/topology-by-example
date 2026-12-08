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
