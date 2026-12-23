---
name: Nontrivial point stabilizers
aliases: []
role: secondary
counted: false
lean: "∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X"
lean_invariant: Homeomorph.nontrivialPointStabilizers_iff
forms:
  noun: nontrivial point stabilizers
  predicate: has nontrivial point stabilizers
  negation: has a trivial point stabilizer
  plural: have nontrivial point stabilizers
  plural_negation: have a trivial point stabilizer
---
## Definition

A space $X$ has **nontrivial point stabilizers** if for every $x\in X$
there is a homeomorphism $X\to X$ other than the identity fixing $x$.
The homeomorphism may depend on $x$.

## Motivation

This property says that fixing one point never removes all the symmetry of a space. A nonempty [rigid](rigid.md) space cannot have it, and neither can a nonempty [uniquely homogeneous](uniquely-homogeneous.md) one. It is unrelated to homogeneity: the [unit interval](../spaces/unit-interval/index.md) has nontrivial point stabilizers but is not [homogeneous](homogeneous.md), and an [indiscrete pair of points](../spaces/indiscrete-pair/index.md) is homogeneous but does not have them.
