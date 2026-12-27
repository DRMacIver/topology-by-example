/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerNodes

/-!
# Countability of eventual predictions

A node where a predictor starts and the predictor itself determine
the entire branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Tree

open Set Filter Function Order PsiPartitions


/-- From stage m onward, the colour of each node supplies the next bit. -/
def Predicts (Z : Set ℕ) (r : Bits) (m : ℕ) : Prop :=
  ∀ n ≥ m, before r n ∈ Z ↔ r n = true

theorem predicts_unique {r s : Bits} {Z : Set ℕ} {m n : ℕ} (hr : Predicts Z r m)
    (hs : Predicts Z s n) (he : before r m = before s n) : r = s := by
  obtain rfl := length_eq he
  ext k
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    rcases lt_or_ge k m with hk | hk
    · exact before_eq.mp he k hk
    have hu := before_eq.mpr ih
    have hv := hr k hk
    rw [hu, hs k hk] at hv
    exact Bool.eq_iff_iff.mpr hv.symm

theorem no_prediction {r : OmegaOne → Bits} (hr : Injective r) (Z : Set ℕ) :
    ¬ ∀ i, IsSuccLimit i → ∀ᶠ n in atTop, before (r i) n ∈ Z ↔ r i n = true := by
  intro h
  let A := {i : OmegaOne | IsSuccLimit i}
  have hg (i : A) : ∃ m, Predicts Z (r i) m := eventually_atTop.mp (h i i.property)
  choose f hf using hg
  have hu : Injective (fun i : A ↦ before (r i) (f i)) :=
    fun i j he ↦ Subtype.ext (hr (predicts_unique (hf i) (hf j) he))
  have hc : A.Countable := countable_coe_iff.mp (hu.countable)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
  have hun : ¬ BddAbove (Ioi b) := not_bddAbove_Ioi b
  obtain ⟨i, hi, he⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove hun hun
  obtain ⟨j, hj⟩ := not_isMin_iff.mp hi.not_isMin
  obtain ⟨a, ha, _, hai⟩ := (he j hj).1
  exact (show b < a from ha).not_ge (hai.le.trans (hb hi))

end TopologyByExample.GammaTowers.Tree
