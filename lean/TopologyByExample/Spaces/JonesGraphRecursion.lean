/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinListing

/-!
# Persistent requests at continuum many stages

At stage i the union of all preceding stages still has size at
most the maximum of ℵ₀ and the size of the initial segment below i.
No regularity of the continuum is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal BernsteinRecursion

variable {P : Type} [Preorder P]

/-- Sizes of upper bounds for nonempty chains can be controlled by an
infinite bound on both the length and the sizes of the terms. -/
def UpperBounds (size : P → Cardinal.{0}) : Prop :=
  ∀ {I : Type} [LinearOrder I] [Nonempty I] (f : I → P), Monotone f →
    ∃ p, (∀ i, f i ≤ p) ∧
      ∀ κ, ℵ₀ ≤ κ → #I ≤ κ → (∀ i, size (f i) ≤ κ) → size p ≤ κ

private noncomputable def cap (i : Index) : Cardinal.{0} := max ℵ₀ #(Iio i)

private theorem cap_mono : Monotone cap := fun _ _ hij ↦
  max_le_max le_rfl (mk_le_mk_of_subset (Iio_subset_Iio hij))

/-- A monotone list of constraints, one enforceable at a time, has
a common realization. The stages need not themselves be countable. -/
theorem realize {size : P → Cardinal.{0}} (hu : UpperBounds size)
    (p : P) (hp : size p ≤ ℵ₀) (R : Index → P → Prop)
    (mono : ∀ i, Monotone (R i))
    (step : ∀ i (q : P) κ, ℵ₀ ≤ κ → κ < 𝔠 → size q ≤ κ →
      ∃ r, q ≤ r ∧ size r ≤ κ ∧ R i r) :
    ∃ q : P, ∀ i, R i q := by
  let Good (i : Index) (f : ∀ j, j < i → P) : Prop :=
    Monotone (fun j : Iio i ↦ f j.val j.property) ∧ ∀ j h, size (f j h) ≤ cap j
  have takeStep (i : Index) (f : ∀ j, j < i → P) :
      ∃ r, Good i f → (∀ j h, f j h ≤ r) ∧ size r ≤ cap i ∧ R i r := by
    by_cases hg : Good i f
    · have bounds : ∃ q : P, (∀ j h, f j h ≤ q) ∧ size q ≤ cap i := by
        rcases isEmpty_or_nonempty (Iio i) with ht | ht
        · exact ⟨p, fun j h ↦ isEmptyElim (⟨j, h⟩ : Iio i), hp.trans (le_max_left _ _)⟩
        obtain ⟨q, hq, hqc⟩ := hu _ hg.1
        exact ⟨q, fun j h ↦ hq ⟨j, h⟩, hqc _ (le_max_left _ _) (le_max_right _ _)
          (fun j ↦ (hg.2 _ j.property).trans (cap_mono j.property.le))⟩
      obtain ⟨q, hq, hqc⟩ := bounds
      obtain ⟨r, hr, hrc, h⟩ := step i q _ (le_max_left _ _)
        (max_lt aleph0_lt_continuum (cardinal_initial i)) hqc
      exact ⟨r, fun _ ↦ ⟨fun j hj ↦ (hq j hj).trans hr, hrc, h⟩⟩
    · exact ⟨p, fun h ↦ (hg h).elim⟩
  choose nextStage hnext using takeStep
  let f := wellFounded_lt.fix (C := fun _ : Index ↦ P) nextStage
  have hf (i : Index) : (∀ j < i, f j ≤ f i) ∧ size (f i) ≤ cap i ∧ R i (f i) := by
    induction i using (wellFounded_lt (α := Index)).induction with
    | h i ih =>
      have he : f i = nextStage i (fun j _ ↦ f j) :=
        WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ P) nextStage i
      rw [he]
      apply hnext
      refine ⟨?_, fun j hj ↦ (ih j hj).2.1⟩
      intro j k hjk
      exact (lt_or_eq_of_le hjk).elim
        (fun hl ↦ (ih k.val k.property).1 j.val hl) (fun heq ↦ heq ▸ le_rfl)
  have fm : Monotone f := by
    intro i j hij
    exact (lt_or_eq_of_le hij).elim ((hf j).1 i) (fun heq ↦ heq ▸ le_rfl)
  have : Nonempty Index := mk_ne_zero_iff.mp (cardinal_index.trans_ne continuum_ne_zero)
  obtain ⟨q, hq, _⟩ := hu _ fm
  exact ⟨q, fun i ↦ mono i (hq i) (hf i).2.2⟩

end TopologyByExample.JonesGraph
