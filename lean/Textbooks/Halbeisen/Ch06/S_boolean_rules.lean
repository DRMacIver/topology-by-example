/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.boolean_rules: further rules of Boolean algebra and of set difference

This item lists further consequences of the Boolean algebra laws: idempotence, double complement,
the rules for the constants `0` and `1`, and the two De Morgan laws. Each listed equation is stated
as its own theorem for an arbitrary Boolean algebra, using Mathlib's `BooleanAlgebra` (the book's
`+`, `·`, `-`, `0`, `1` are `⊔`, `⊓`, `ᶜ`, `⊥`, `⊤`). The set-theoretic De Morgan law is stated for
subsets `X, Y` of a set `S`, as in the book. The propositional form of the De Morgan law is stated
for arbitrary propositions, which models the book's arbitrary sentences `φ` and `ψ`.

No degenerate-case hypothesis is added. No claim of this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

section BooleanRules

variable {B : Type u} [BooleanAlgebra B]

/-- Halbeisen 6.S.boolean_rules. In a Boolean algebra the sum of an element with itself is the
element itself. -/
theorem boolean_sup_self (u : B) : u ⊔ u = u := by
  exact sup_idem u

/-- Halbeisen 6.S.boolean_rules. In a Boolean algebra the product of an element with itself is the
element itself. -/
theorem boolean_inf_self (u : B) : u ⊓ u = u := by
  exact inf_idem u

/-- Halbeisen 6.S.boolean_rules. In a Boolean algebra the complement of the complement of an element
is the element itself. -/
theorem boolean_compl_compl (u : B) : uᶜᶜ = u := by
  exact compl_compl u

/-- Halbeisen 6.S.boolean_rules. Adding the zero element `0` (Mathlib's `⊥`) to an element leaves it
unchanged. -/
theorem boolean_sup_bot (u : B) : u ⊔ ⊥ = u := by
  exact sup_bot_eq u

/-- Halbeisen 6.S.boolean_rules. Multiplying an element by the zero element `0` (Mathlib's `⊥`)
gives `0`. -/
theorem boolean_inf_bot (u : B) : u ⊓ ⊥ = ⊥ := by
  exact inf_bot_eq u

/-- Halbeisen 6.S.boolean_rules. Adding the unit element `1` (Mathlib's `⊤`) to an element gives `1`. -/
theorem boolean_sup_top (u : B) : u ⊔ ⊤ = ⊤ := by
  exact sup_top_eq u

/-- Halbeisen 6.S.boolean_rules. Multiplying an element by the unit element `1` (Mathlib's `⊤`)
leaves it unchanged. -/
theorem boolean_inf_top (u : B) : u ⊓ ⊤ = u := by
  exact inf_top_eq u

/-- Halbeisen 6.S.boolean_rules, first De Morgan law. The complement of a sum is the product of the
complements. -/
theorem boolean_compl_sup (u v : B) : (u ⊔ v)ᶜ = uᶜ ⊓ vᶜ := by
  exact compl_sup

/-- Halbeisen 6.S.boolean_rules, second De Morgan law. The complement of a product is the sum of the
complements. -/
theorem boolean_compl_inf (u v : B) : (u ⊓ v)ᶜ = uᶜ ⊔ vᶜ := by
  exact compl_inf

end BooleanRules

section SetDifference

variable {α : Type u}

/-- Halbeisen 6.S.boolean_rules, set-theoretic De Morgan law. For subsets `X` and `Y` of `S`, the
complement in `S` of the union is the intersection of the complements in `S`. -/
theorem set_diff_union_eq_inter_diff (S X Y : Set α) (hX : X ⊆ S) (hY : Y ⊆ S) :
    S \ (X ∪ Y) = (S \ X) ∩ (S \ Y) := by
  -- The subset hypotheses are not needed: the identity holds for all sets.
  have _hXused := hX
  have _hYused := hY
  ext x
  simp only [mem_sdiff, mem_union, mem_inter_iff]
  tauto

end SetDifference

section Propositional

/-- Halbeisen 6.S.boolean_rules, propositional De Morgan law. The negation of a disjunction is
equivalent to the conjunction of the negations. The book's sentences `φ` and `ψ` are modelled by
arbitrary Lean propositions. -/
theorem not_or_iff_not_and_not (φ ψ : Prop) : ¬(φ ∨ ψ) ↔ ¬φ ∧ ¬ψ := by
  exact not_or

end Propositional

end Halbeisen
