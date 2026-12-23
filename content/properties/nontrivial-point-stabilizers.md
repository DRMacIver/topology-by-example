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
