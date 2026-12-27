/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleLower

/-!
# Simultaneous descending sequences of infinite sets modulo finite

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

/-- Build two descending sequences together, thinning both sets
at each stage to meet a single joint requirement. -/
theorem ladder (hd : dominatingNumber = ℵ₁) (P : BoundingIndex → (Bool → Set ℕ) → Prop)
    (step : ∀ a (r : Bool → Set ℕ), (∀ i, (r i).Infinite) →
      ∃ s, (∀ i, (s i : Set ℕ).Infinite ∧ s i ⊆ r i) ∧ P a s) :
    ∃ q : BoundingIndex → Bool → Set ℕ, ∀ a, P a (q a) ∧
      ∀ i, (q a i).Infinite ∧ ∀ b < a, q a i ⊆* q b i := by
  classical
  let Good (a : BoundingIndex) (F : Iio a → Bool → Set ℕ) (s : Bool → Set ℕ) :=
    P a s ∧ ∀ i, (s i).Infinite ∧ ∀ b, s i ⊆* F b i
  let choose (a : BoundingIndex) (F : Iio a → Bool → Set ℕ) :=
    if h : ∃ s, Good a F s then h.choose else fun _ ↦ ∅
  let q : BoundingIndex → Bool → Set ℕ :=
    wellFounded_lt.fix fun a rec ↦ choose a (fun b ↦ rec b.val b.property)
  have he (a : BoundingIndex) : q a = choose a (fun b ↦ q b.val) := by
    dsimp only [q]
    rw [WellFounded.fix_eq]
  refine ⟨q, fun a ↦ ?_⟩
  induction a using WellFoundedLT.induction with
  | _ a ih =>
    have : Countable (Iio a) := countable_before hd a
    have aux (i : Bool) : ∃ s : Set ℕ, s.Infinite ∧ ∀ b : Iio a, s ⊆* q b.val i := by
      refine lower (fun b : Iio a ↦ q b.val i) (fun b ↦ ((ih _ b.property).2 i).1) ?_
      intro b c h
      rcases h.eq_or_lt with rfl | h
      · exact .rfl
      exact ((ih _ c.property).2 i).2 _ h
    choose r hr hs using aux
    obtain ⟨s, hh, hp⟩ := step a r hr
    have hall : ∃ t, Good a (fun b ↦ q b.val) t :=
      ⟨s, hp, fun i ↦ ⟨(hh i).1, fun b ↦
        (almostSubset_of_subset (hh i).2).trans (hs i b)⟩⟩
    have hg : Good a (fun b ↦ q b.val) (q a) := by
      rw [he a]
      unfold choose
      rw [dite_eq_left hall]
      exact hall.choose_spec
    exact ⟨hg.1, fun i ↦ ⟨(hg.2 i).1, fun b hb ↦ (hg.2 i).2 ⟨b, hb⟩⟩⟩

end TopologyByExample.MichaelScale
