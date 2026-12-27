/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.ColouredGuess

/-!
# Guessing sets and finite tuples

The coloured guessing principle can be transferred along the order
isomorphism between the two copies of the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DiamondRows

open Tsaban

/-- A tagged guess of a set of labels. The tag zero is reserved for supports. -/
structure Oracle where
  /-- The proposed tag and labels. -/
  guess : Ω → ℕ × Set Ω
  /-- A correct guess can be made at a nonzero stage closed under any one function. -/
  predict : ∀ (m : ℕ) (S : Set Ω) (f : Ω → Ω), ∃ a, ⊥ < a ∧ (∀ b < a, f b < a) ∧
    guess a = (m, S ∩ Iio a)

private def iso : Ω ≃o Coloured.I :=
  OmegaOne.mk.symm.trans <|
    ({ toFun := fun x ↦
         ⟨x.val, by simpa only [Nat.cast_zero, zero_add, Nat.cast_one] using x.property⟩
       invFun := fun x ↦
         ⟨x.val, by simpa only [Nat.cast_zero, zero_add, Nat.cast_one] using x.property⟩
       left_inv := fun _ ↦ rfl
       right_inv := fun _ ↦ rfl
       map_rel_iff' := Iff.rfl } :
      Iio (Ordinal.omega 1) ≃o Iio (Ordinal.omega (0 + 1 : ℕ))).trans Ordinal.ToType.mk

/-- Use the ladder part of the coloured diamond sequence. -/
theorem exists_oracle (h : OrdinalCombinatorics.Diamond) : Nonempty Oracle := by
  obtain ⟨d⟩ := Coloured.exists_oracle h
  let g (a : Ω) : ℕ × Set Ω := match d.g (iso a) with
    | .ladder m S => (m, iso ⁻¹' S)
    | .covers _ => (0, ∅)
  refine ⟨g, ?_⟩
  intro m S f
  obtain ⟨a, hl, hc, he⟩ := d.ladder m (iso '' S) (iso ∘ f ∘ iso.symm)
  refine ⟨iso.symm a, ?_, ?_, ?_⟩
  · have hn := hl.not_isMin
    rw [not_isMin_iff] at hn
    obtain ⟨b, hb⟩ := hn
    exact bot_le.trans_lt (iso.symm.strictMono hb)
  · intro b hb
    have h' := hc (iso b) (iso.lt_symm_apply.mp hb)
    simpa only [Function.comp_apply, OrderIso.symm_apply_apply, ← iso.lt_symm_apply] using h'
  simp only [g, OrderIso.apply_symm_apply, he, preimage_inter,
    preimage_image_eq _ iso.injective, OrderIso.preimage_Iio]

namespace Oracle

variable (D : Oracle)

/-- Every countable support occurs at a later stage with tag zero. -/
theorem support_guess {I : Set Ω} (hc : I.Countable) :
    ∃ a, I ⊆ Iio a ∧ D.guess a = (0, I) := by
  obtain ⟨r, hr⟩ := OmegaOne.bddAbove_of_countable hc
  obtain ⟨a, ha, h, he⟩ := D.predict 0 I fun _ ↦ r
  have hs : I ⊆ Iio a := fun _ hi ↦ (hr hi).trans_lt (h ⊥ ha)
  exact ⟨a, hs, he.trans (by rw [inter_eq_left.mpr hs])⟩

end Oracle

end TopologyByExample.DiamondRows
