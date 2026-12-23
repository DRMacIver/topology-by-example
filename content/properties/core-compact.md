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

Core-compactness is the form of local compactness that can be stated in terms of open sets alone, without mentioning compact ones. It is [exactly the condition on a space for function spaces from it to behave well](../theorems/day-kelly-exponentiability.md): the core-compact spaces are the exponentiable ones. Every [locally compact](../theorems/locally-compact-implies-core-compact.md) space is core-compact, and the converse holds for [sober](../theorems/sober-core-compact-implies-locally-compact.md) spaces, in particular for Hausdorff ones.
