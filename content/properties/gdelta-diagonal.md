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

Every [submetrizable](../theorems/submetrizable-implies-gdelta-diagonal.md) space has a $G_\delta$-diagonal, and in particular so does every [metrizable](metrizable.md) space. The property implies that [points are $G_\delta$ sets](../theorems/gdelta-diagonal-implies-gdelta-points.md). In the presence of compactness it recovers metrizability: a [compact](compact.md) Hausdorff space with a $G_\delta$-diagonal is metrizable. The [one-point extension of $\omega_1$](../spaces/omega-one-plus-one/index.md) is compact and Hausdorff but has no such diagonal.
