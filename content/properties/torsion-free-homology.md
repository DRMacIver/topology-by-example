---
name: Torsion-free homology
aliases: [has torsion-free homology]
role: secondary
lean: TopologyByExample.TorsionFreeHomologySpace X
lean_invariant: TopologyByExample.Homeomorph.torsionFreeHomologySpace_iff
forms:
  noun: torsion-free homology
  predicate: has torsion-free homology
  negation: does not have torsion-free homology
  plural: have torsion-free homology
  plural_negation: do not have torsion-free homology
---
## Definition

A space $X$ **has torsion-free homology** if for every integer $n \ge 0$ the
integral singular homology group $H_n(X; \mathbb{Z})$ has no nonzero element
annihilated by a positive integer.

Every [acyclic](acyclic.md) space has torsion-free homology.

## Motivation

Torsion-free integral homology means that the homology groups $H_n(X; \mathbb{Z})$ carry no finite-order algebraic invariants, so the universal coefficient theorem simplifies and homology with arbitrary coefficients is determined directly by the integral Betti numbers. Every [acyclic](acyclic.md) space, as well as spheres, tori, and complex projective spaces, has torsion-free homology, whereas non-orientable closed surfaces such as the [real projective plane](../spaces/real-projective-plane/index.md) exhibit $2$-torsion in $H_1$. The property is a homotopy invariant that separates spaces with purely free-abelian homological behaviour from those with torsion phenomena.
