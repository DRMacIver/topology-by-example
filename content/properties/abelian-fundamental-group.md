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

An abelian fundamental group is a basic algebraic invariant that measures how far a space's loops commute up to homotopy, bridging [simply connected](simply-connected.md) spaces and general spaces with non-abelian fundamental groups. For a [path connected](path-connected.md) space, the Hurewicz theorem identifies the abelianisation of $\pi_1(X)$ with the first integral homology group $H_1(X; \mathbb{Z})$, so having an abelian fundamental group means that $\pi_1(X)$ and $H_1(X; \mathbb{Z})$ coincide. Spaces with extra algebraic structure, such as topological groups and [H-spaces](h-space.md), automatically satisfy this property by the Eckmann–Hilton argument.
