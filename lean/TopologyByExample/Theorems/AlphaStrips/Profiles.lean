/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaStrips.Motion
import all TopologyByExample.Theorems.AlphaFibres.Deletion
import all TopologyByExample.Theorems.AlphaMoving.Quotients
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A compactum can fall from the first property to just the fourth

One convergent sequence of tips suffices. In the full-sized system
the fourth property survives under every proper image. All countable
products of the spaces before and after the collapse preserve
strong Fréchet selection and the fourth property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Strips.System

open CardinalCharacteristics

variable (s : System) {J : Set BoundingIndex} {C : Set ℕ}

/-- The three calculations. The criterion for the ordinary profile
involves the missing columns, and the genuine moving-row test
involves the present columns. The combined test depends on the
number of strips alone. -/
theorem profiles (J : Set BoundingIndex) (C : Set ℕ) :
    let X := s.K J C
    (∀ k, Space k X ↔ #J < boundingNumber ∨ Cᶜ.Finite ∨ k = .four) ∧
    (MovingRows (∞ : X) ↔ #J < boundingNumber ∨ C.Finite) ∧
    (∀ k, [#J < boundingNumber ∨ k = .four, Motion.Level X k, SequenceQuotients k X,
      ProperImages k X, AllProperImages k X].TFAE) := by
  have := s.hausdorff J C
  refine ⟨fun k ↦ ⟨fun h ↦ ?_, ?_⟩, (s.moving J C).out 5 1, fun k ↦ ?_⟩
  · by_cases he : k = .four
    · exact .inr (.inr he)
    have hl : k.index ≤ Kind.three.index := by cases k <;> first | decide | contradiction
    exact (s.good_of_three (h.weaken hl)).imp_right Or.inl
  · rintro (hj | hc | rfl)
    · exact (s.one (.inl hj)).weaken (by cases k <;> decide)
    · exact (s.one (.inr hc)).weaken (by cases k <;> decide)
    exact (s.strong _ _).alphaFour
  tfae_have 1 → 5 := by
    rintro (hj | rfl)
    · exact fun _ _ _ hp hq ↦ (s.small hj C _ _ hp hq).weaken (by cases k <;> decide)
    exact s.all_four _ _
  tfae_have 5 → 4 := AllProperImages.first
  tfae_have 4 → 3 := ProperImages.sequence
  tfae_have 3 → 2 := Motion.sequence_iff.mp
  tfae_have 2 → 1 := by
    intro h
    by_cases he : k = .four
    · exact .inr he
    have hl : k.index ≤ Kind.three.index := by cases k <;> first | decide | contradiction
    exact .inl (s.small_of_motion ((Motion.hierarchy _).2.1 _ _ hl h))
  tfae_finish

/-- From the presentation with all columns, deleting any infinite
subfamily of the column tips loses all of the first four properties.
There is only one nonsingleton fibre. -/
theorem collapse (hj : boundingNumber ≤ #J) (hc : Cᶜ.Infinite) :
    Space .one (s.K J univ) ∧ Space .four (s.K J C) ∧ ¬Space .three (s.K J C) ∧
    ∃ q : s.K J univ → s.K J C,
      FirstFibres q ∧ q ∞ = ∞ ∧ (∀ y, y ≠ ∞ → ∃ z, q ⁻¹' {y} = {z}) ∧
      Nonempty (OnePoint ℕ ≃ₜ ↥(q ⁻¹' {∞})) := by
  refine ⟨s.full J, (s.strong J C).alphaFour,
    fun h ↦ hc ((s.good_of_three h).resolve_left hj.not_gt), ?_⟩
  have : T2Space (s.K J univ) := s.hausdorff _ _
  have : T2Space (s.K J C) := s.hausdorff _ _
  have he := s.difference J (C := univ) (D := C)
  rw [compl_eq_univ_sdiff] at hc
  obtain ⟨q, hp, -, hq, hi, hs, ht⟩ := Psi.quotient_by_deletion (s.almostDisjoint J univ)
    (s.monotone J (subset_univ C)) (he.symm ▸ (to_countable _).image _)
    (he.symm ▸ hc.image injective_column.injOn)
  refine ⟨q, FirstFibres.of_countable hp.isProperMap hq (fun y ↦ ?_), hi, hs, ht⟩
  by_cases hy : y = ∞
  · subst y
    obtain ⟨e⟩ := ht
    have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
    exact countable_coe_iff.mp e.symm.injective.countable
  obtain ⟨z, hz⟩ := hs y hy
  rw [hz]
  exact countable_singleton z

end TopologyByExample.Alpha.Strips.System
