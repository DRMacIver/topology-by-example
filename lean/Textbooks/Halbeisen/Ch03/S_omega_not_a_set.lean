/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03
import Halbeisen.Ch03.I3_1

/-!
# Halbeisen 3.S.omega_not_a_set: the class of ordinals is not a set

The item states that the class Ω of all ordinals is not a set. The formal statement says that the glossary
class `omegaClass`, whose members are the ordinals of the set-level vocabulary, is not the coercion of any
set; "is a set" is the glossary notion `IsSetClass`. Equivalently, no set has exactly the ordinals as its
members. The statement is about the universe `ZFSet.{u}` and carries no added hypothesis. The proof follows
the book's argument: if the ordinals formed a set `x`, then `x` would be transitive and well-ordered by `∈`,
hence an ordinal, so `x ∈ x`, contradicting the fact that no ordinal belongs to itself (Fact 3.1). The
ordinal facts it needs are proved inline, so it does not depend on the statements of Theorem 3.2.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.omega_not_a_set. The class of all ordinals is not a set: no pure set has exactly the
ordinals as its members. -/
theorem not_isSetClass_omegaClass : ¬ IsSetClass.{u} omegaClass.{u} := by
  rintro ⟨x, hx⟩
  -- Membership in the set `x` is membership in the class `Ω`, that is, being an ordinal.
  have hmem : ∀ y : ZFSet.{u}, y ∈ x ↔ y.IsOrdinal := by
    intro y
    have h : y ∈ (x : ZFClass.{u}) ↔ y ∈ omegaClass.{u} := by rw [hx]
    exact h
  -- The class `Ω` is transitive: members of ordinals are ordinals.
  have hxT : x.IsTransitive := by
    rw [transitive_set_iff]
    intro y hy z hz
    exact (hmem z).2 (((hmem y).1 hy).mem hz)
  -- The class `Ω` is well-ordered by `∈`, so the set `x` is an ordinal.
  have hxO : x.IsOrdinal := by
    rw [isOrdinal_iff]
    refine ⟨hxT, ?_, fun s hs hne => ?_⟩
    · intro y₁ h₁ y₂ h₂
      exact ((hmem y₁).1 h₁).mem_trichotomous ((hmem y₂).1 h₂)
    · obtain ⟨z, hz, hmin⟩ := ZFSet.mem_wf.has_min {y | y ∈ s} hne
      exact ⟨z, hz, hz, fun y hy hys => hmin y hys hy⟩
  -- Hence `x` is an ordinal, so `x` belongs to `Ω = x`, which contradicts Fact 3.1.
  have hxx : x ∈ x := (hmem x).2 hxO
  exact not_mem_self_of_mem_omegaClass x (show x.IsOrdinal from hxO) hxx

end Halbeisen
