---
name: Abelian fundamental group
aliases: [has abelian fundamental group]
role: secondary
lean: TopologyByExample.AbelianFundamentalGroupSpace X
lean_invariant: TopologyByExample.Homeomorph.abelianFundamentalGroupSpace_iff
forms:
  noun: an abelian fundamental group
  predicate: has an abelian fundamental group
  negation: does not have an abelian fundamental group
  plural: have an abelian fundamental group
  plural_negation: do not have an abelian fundamental group
---
## Definition

A space $X$ **has an abelian fundamental group** if the fundamental group
$\pi_1(X, x)$ is abelian at every basepoint $x \in X$.

In a nonempty [path connected](path-connected.md) space, the fundamental groups
at different basepoints are isomorphic, so the condition holds at every
basepoint once it holds at one. Every [simply connected](simply-connected.md)
space and every path connected [H-space](h-space.md) has an abelian fundamental
group.

## Motivation

When the fundamental groups of a space are abelian, loops based at a point commute up to homotopy, whatever the order in which they are traversed. This holds in every [simply connected](simply-connected.md) space, where the groups are trivial. Commuting loops also come from multiplication: every space that [admits a topological group structure](../theorems/admits-topological-group-structure-implies-abelian-fundamental-group.md) has abelian fundamental groups, and so does every [path connected H-space](../theorems/path-connected-h-space-implies-abelian-fundamental-group.md). The [figure eight](../spaces/figure-eight/index.md) is a basic example where the property fails.
