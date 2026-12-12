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
