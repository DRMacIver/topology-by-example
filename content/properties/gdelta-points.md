---
name: '$G_\delta$ points'
aliases: [Countable pseudocharacter]
role: secondary
cross_ids:
  pi-base: P000191
lean: '∀ x : X, IsGδ ({x} : Set X)'
lean_invariant: TopologyByExample.Homeomorph.gdeltaPoints_iff
forms:
  noun: '$G_\delta$ points'
  predicate: 'has $G_\delta$ points'
  negation: 'does not have $G_\delta$ points'
  plural: 'have $G_\delta$ points'
  plural_negation: 'do not have $G_\delta$ points'
---
## Definition

A space $X$ has **$G_\delta$ points** if each singleton $\{x\}$ is a countable intersection of open subsets of $X$.

## Motivation

In a T₁ space each point is the intersection of its neighbourhoods, and here countably many of them are enough. The property holds in every [first countable T₁](../theorems/first-countable-t1-implies-gdelta-points.md) space, and for [compact](compact.md) Hausdorff spaces the converse is true. In general it is weaker, as the [Arens–Fort space](../spaces/arens-fort-space/index.md) shows. It also bounds cardinality: a [compact space whose points are $G_\delta$ sets](../theorems/compact-gdelta-points-implies-cardinality-at-most-c.md) has at most $\mathfrak c$ points.
