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

The autohomeomorphism group of a topological space records its internal symmetries, and requiring this group to be abelian restricts how those symmetries can interact. It sits between [rigid](rigid.md) spaces, which have no nontrivial self-homeomorphisms at all, and spaces with rich non-abelian symmetry groups such as Euclidean spaces or discrete spaces of size at least three. Comparing this property with [homogeneity](homogeneous.md) highlights how a space can be symmetric enough to move any point to any other while still having a commutative symmetry group, as happens for finite cyclic structures or certain connected continua.
