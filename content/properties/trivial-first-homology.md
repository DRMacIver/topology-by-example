---
name: Trivial first homology
aliases: [has trivial first homology]
role: secondary
lean: TopologyByExample.TrivialFirstHomologySpace X
lean_invariant: TopologyByExample.Homeomorph.trivialFirstHomologySpace_iff
forms:
  noun: trivial first homology
  predicate: has trivial first homology
  negation: does not have trivial first homology
  plural: have trivial first homology
  plural_negation: do not have trivial first homology
---
## Definition

A space $X$ **has trivial first homology** if its first integral singular
homology group $H_1(X; \mathbb{Z})$ is trivial.

In a nonempty [path connected](path-connected.md) space, the Hurewicz theorem
identifies $H_1(X; \mathbb{Z})$ with the abelianisation of $\pi_1(X, x)$. Thus
every [simply connected](simply-connected.md) space and every
[acyclic](acyclic.md) space has trivial first homology, while a nonempty path
connected space with both an
[abelian fundamental group](abelian-fundamental-group.md) and trivial first
homology is simply connected.

## Motivation

Having trivial first homology captures the vanishing of one-dimensional
homological obstructions, weakening [simple connectedness](simply-connected.md)
by passing to the abelianisation of the fundamental group. It distinguishes
spaces with non-trivial perfect fundamental group from simply connected ones,
and sits naturally alongside [acyclicity](acyclic.md) among algebraic invariants
of topological spaces.
