/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.2: the Δ-system lemma

The item states that every uncountable family of finite sets contains an uncountable subfamily and a
finite set Δ such that any two distinct members of the subfamily intersect exactly in Δ. The family
is a set of subsets of an arbitrary type `α` (universe `u`), each member carrying a finiteness
hypothesis, and "uncountable" is the negation of `Set.Countable`, which in the glossary means finite
or countably infinite. The statement is the single existential claim of the lemma; its proof is
deferred to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 14.2. For an uncountable collection `E` of finite sets, we find an uncountable
sub-collection `C ⊆ E` and a finite set `Δ` so that any two different members of `C` meet exactly
in `Δ`. -/
theorem exists_uncountable_delta_system {α : Type u} (E : Set (Set α))
    (hfin : ∀ x ∈ E, x.Finite) (hE : ¬ E.Countable) :
    ∃ C ⊆ E, ¬ C.Countable ∧ ∃ Δ : Set α, Δ.Finite ∧
      ∀ x ∈ C, ∀ y ∈ C, x ≠ y → x ∩ y = Δ := by
  sorry

end Halbeisen
