/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestSmall

/-!
# Finite test criteria for both forms of Tall's question

The ordinary obstruction is exactly failure of simultaneous separation
in a universal matrix. The stronger obstruction corresponds to a
universal matrix with a countable alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal

theorem obstruction_iff {κ : Cardinal.{0}} : Obstruction κ ↔
    ∃ D : Data, #D.Y = ℵ₁ ∧ #D.I < κ ∧ D.Universal ∧ ¬ D.Separates := by
  constructor
  · rintro ⟨X, t, Y, -, -, -, -, hy, ⟨F, hf, hw⟩, hn⟩
    exact ⟨matrix hw, hy, hf, captures_answers hw,
      fun h ↦ hn (separated_of_matrix hw h)⟩
  rintro ⟨D, hy, hi, h, hn⟩
  exact D.obstruction hy hi h hn

theorem countable_labels {X : Type} [TopologicalSpace X] {Y : Set X} {F : Set (Y → Set X)}
    (h : Witnesses Y F) (hs : OnlySmall Y) (f : F) : (range (answers Y f.val)).Countable := by
  let a := rangeFactorization (answers Y f.val)
  obtain ⟨e, he⟩ := (show Function.Surjective a from
    rangeFactorization_surjective).hasRightInverse
  have hc : (range e).Countable := by
    refine hs _ f.val (fun y _ ↦ basic_nbhd h f y) ?_
    rintro _ ⟨y, rfl⟩ _ ⟨z, rfl⟩ hn
    apply differing_answers Y
    intro heq
    have he' : a (e y) = a (e z) := Subtype.ext heq
    exact hn (congrArg e ((he y).symm.trans (he'.trans (he z))))
  apply Set.countable_coe_iff.mp
  have := hc.to_subtype
  exact (show Function.Injective (rangeFactorization e) from
    fun _ _ h ↦ he.injective (congrArg Subtype.val h)).countable

theorem strong_iff {κ : Cardinal.{0}} : StrongObstruction κ ↔
    ∃ (Y I : Type) (p : I → Y → ℕ), #Y = ℵ₁ ∧ #I < κ ∧ Captures p := by
  constructor
  · rintro ⟨X, t, Y, -, -, -, -, hy, ⟨F, hf, hw⟩, hs⟩
    choose e he using fun f ↦ @Countable.exists_injective_nat
      (range (answers Y (f : F).val)) (countable_labels hw hs f).to_subtype
    refine ⟨Y, F, fun f y ↦ e f (rangeFactorization (answers Y f.val) y), hy, hf,
      fun A ↦ ?_⟩
    obtain ⟨f, h⟩ := captures_answers hw A
    exact ⟨f, fun y ha z hb heq ↦ h y ha z hb (congrArg Subtype.val (he f heq))⟩
  rintro ⟨Y, I, p, hy, hi, h⟩
  let D := ofCaptures p h
  have : Countable D.K := inferInstanceAs (Countable ℕ)
  exact D.strong_obstruction hy hi h

end TopologyByExample.FiniteTests
