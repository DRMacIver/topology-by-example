---
name: Torsion homeomorphism group
aliases: [periodic homeomorphism group]
role: secondary
lean: TopologyByExample.TorsionHomeomorphismGroup X
lean_invariant: TopologyByExample.Homeomorph.torsionHomeomorphismGroup_iff
forms:
  noun: a torsion homeomorphism group
  predicate: has a torsion homeomorphism group
  negation: does not have a torsion homeomorphism group
  plural: have a torsion homeomorphism group
  plural_negation: do not have a torsion homeomorphism group
---
## Definition

A space $X$ has a **torsion homeomorphism group** if every autohomeomorphism
$h \colon X \to X$ has finite order, meaning that there exists a positive integer
$n \ge 1$ such that $h^n = \mathrm{id}_X$.

Every space with a [finite homeomorphism group](finite-homeomorphism-group.md)
has a torsion homeomorphism group.

## Motivation

Here every autohomeomorphism becomes the identity when it is repeated often enough, so there are no symmetries like the translations of the [real line](../spaces/real-line/index.md) or the irrational rotations of the [circle](../spaces/circle/index.md). The property holds whenever the [homeomorphism group is finite](../theorems/finite-homeo-implies-torsion-homeo.md), in particular in every [rigid](rigid.md) space. A [discrete space with this property is finite](../theorems/discrete-torsion-homeo-implies-finite.md), since an infinite set has a permutation of infinite order.
