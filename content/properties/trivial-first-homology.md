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

For a path connected space, trivial first homology says that the fundamental group equals its commutator subgroup. This is weaker than [simple connectedness](../theorems/simply-connected-implies-trivial-first-homology.md): the [Higman ray](../spaces/higman-ray/index.md) has trivial first homology but is not simply connected. Every [acyclic](../theorems/acyclic-implies-trivial-first-homology.md) space has the property.
