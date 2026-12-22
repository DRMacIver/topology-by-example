---
name: '$G_\delta$-diagonal'
aliases: []
role: secondary
cross_ids:
  pi-base: P000106
lean: 'IsGδ (Set.diagonal X)'
lean_invariant: TopologyByExample.Homeomorph.gdeltaDiagonal_iff
forms:
  noun: 'a $G_\delta$-diagonal'
  predicate: 'has a $G_\delta$-diagonal'
  negation: 'does not have a $G_\delta$-diagonal'
  plural: 'have a $G_\delta$-diagonal'
  plural_negation: 'do not have a $G_\delta$-diagonal'
---
## Definition

A space $X$ has **a $G_\delta$-diagonal** if the diagonal $\Delta_X = \{(x,x) : x \in X\}$ is a countable intersection of open subsets of $X \times X$ in the product topology.

## Motivation

Having a $G_\delta$-diagonal is a central metrization-theoretic property that strengthens having [$G_\delta$-points](gdelta-points.md) and is shared by all [metrizable](metrizable.md), [submetrizable](submetrizable.md), and [developable](developable.md) spaces. By Šneider's theorem, every [compact](compact.md) [Hausdorff](t2.md) space with a $G_\delta$-diagonal is metrizable, and Chaber's theorem extends this to countably compact Hausdorff spaces. It is also a key ingredient in Borges's and Ceder's metrization theorems for generalised metric spaces.
