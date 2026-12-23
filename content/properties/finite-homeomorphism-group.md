---
name: Finite homeomorphism group
aliases: [finitely many autohomeomorphisms]
role: secondary
lean: TopologyByExample.FiniteHomeomorphismGroup X
lean_invariant: TopologyByExample.Homeomorph.finiteHomeomorphismGroup_iff
forms:
  noun: a finite homeomorphism group
  predicate: has a finite homeomorphism group
  negation: does not have a finite homeomorphism group
  plural: have a finite homeomorphism group
  plural_negation: do not have a finite homeomorphism group
---
## Definition

A space $X$ has a **finite homeomorphism group** if the group $\mathrm{Homeo}(X)$
of all autohomeomorphisms $h \colon X \to X$ is finite.

In particular, every [rigid](rigid.md) space and every [finite](finite.md) space
has a finite homeomorphism group.

## Motivation

A finite homeomorphism group is a weakening of [rigidity](../theorems/rigid-implies-finite-homeomorphism-group.md), where the group is trivial. It implies that the group is [countable](../theorems/finite-homeo-implies-countable-homeo.md) and that it is a [torsion group](../theorems/finite-homeo-implies-torsion-homeo.md). Every [finite](../theorems/finite-implies-finite-homeomorphism-group.md) space has the property. Infinite spaces that have it are not very symmetric, since a [homogeneous space with finite homeomorphism group is finite](../theorems/homogeneous-finite-homeo-implies-finite.md).
