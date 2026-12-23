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

Having $G_\delta$ points (also called countable pseudocharacter) is a natural weakening of [first countability](first-countable.md) in [T₁](t1.md) spaces, asking only that countably many open sets cut out each point rather than form a neighbourhood base. It is implied by having a [$G_\delta$-diagonal](gdelta-diagonal.md) or being a [$G_\delta$ space](gdelta-space.md), and for [compact](compact.md) [Hausdorff](t2.md) spaces it is equivalent to first countability. It is a standard invariant in cardinal-function theory, where it enters bounds on the cardinality of Hausdorff and compact spaces.
