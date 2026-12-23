---
name: Core-compact
aliases: [exponentiable]
role: secondary
lean: TopologyByExample.CoreCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.coreCompactSpace_iff
forms:
  adjective: core-compact
  predicate: is core-compact
  negation: is not core-compact
  plural: are core-compact
  plural_negation: are not core-compact
---
## Definition

For open subsets $V, U$ of a topological space $X$, write $V \ll U$ ($V$ is *[way below](../glossary/way-below-relation.md)* $U$) if $V \subseteq U$ and every open cover of $U$ has a finite subcover of $V$.

A space $X$ is **core-compact** if for every open set $U \subseteq X$ and every point $x \in U$, there exists an open set $V \subseteq X$ with $x \in V$ and $V \ll U$.

Equivalently, the lattice of open subsets of $X$ ordered by inclusion is a continuous lattice: each open set $U$ is the union of the open sets $V$ with $V \ll U$.

## Motivation

Core-compactness is the exact condition for a space to be exponentiable in the category of topological spaces: the functor $X \times (-)$ preserves quotient maps and has a right adjoint precisely when $X$ is core-compact. Every [locally compact](locally-compact.md) space is core-compact, and for [sober](sober.md) spaces—in particular all [Hausdorff](t2.md) spaces—the two properties coincide, making core-compactness the natural non-Hausdorff generalisation of local compactness in domain theory and locale theory.
