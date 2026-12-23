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

When integral homology has no torsion, much of it can be computed over the rational numbers. For example, a [rationally acyclic](../theorems/rationally-acyclic-torsion-free-homology-implies-acyclic.md) space with torsion-free homology is acyclic. The [circle](../spaces/circle/index.md) and the [sphere](../spaces/sphere/index.md) have torsion-free homology, and so has every [R₁ space of dimension at most one](../theorems/r1-dimension-one-torsion-free-homology.md). The [real projective plane](../spaces/real-projective-plane/index.md) does not, because its first homology group has two elements.
