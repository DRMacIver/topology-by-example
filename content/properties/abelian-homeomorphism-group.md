---
name: Abelian homeomorphism group
aliases: [commutative homeomorphism group]
role: secondary
lean: TopologyByExample.AbelianHomeomorphismGroup X
lean_invariant: TopologyByExample.Homeomorph.abelianHomeomorphismGroup_iff
forms:
  noun: an abelian homeomorphism group
  predicate: has an abelian homeomorphism group
  negation: does not have an abelian homeomorphism group
  plural: have an abelian homeomorphism group
  plural_negation: do not have an abelian homeomorphism group
---
## Definition

A space $X$ has an **abelian homeomorphism group** if $f \circ g = g \circ f$
for all autohomeomorphisms $f, g \colon X \to X$.

Every [rigid](rigid.md) space has an abelian homeomorphism group, since its
autohomeomorphism group is trivial.

## Motivation

The autohomeomorphisms of a space describe its symmetries, and this property asks that any two of them commute. It holds in every [rigid](../theorems/rigid-implies-abelian-homeomorphism-group.md) space, which has no symmetry except the identity, and fails in every [discrete space with at least three points](../theorems/discrete-ge-three-implies-not-abelian-homeomorphism-group.md). Commutativity interacts strongly with [homogeneity](homogeneous.md): a homogeneous space with abelian homeomorphism group is [uniquely homogeneous](../theorems/homogeneous-abelian-homeo-implies-uniquely-homogeneous.md).
