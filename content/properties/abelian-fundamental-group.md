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
