/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Vendor.TallIdealPart01
import Mathlib.Tactic.Choose

/-!
# P⁺ ideals and finite selections

A decreasing sequence of positive sets admits a positive pseudointersection
exactly when we may take finitely many points from each with positive
union. In particular every Fσ ideal has this property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Timing

/-- Positive pseudointersections for decreasing sequences. -/
def PPlus (J : Set (Set ℕ)) : Prop :=
  ∀ U : ℕ → Set ℕ, Antitone U → (∀ n, U n ∉ J) →
    ∃ H ∉ J, ∀ n, (H \ U n).Finite

variable {J : Set (Set ℕ)}

/-- The finite selection form is useful for pasting convergent sets. -/
theorem pPlus_iff (hj : Law J) :
    PPlus J ↔ ∀ U : ℕ → Set ℕ, Antitone U → (∀ n, U n ∉ J) →
      ∃ C : ℕ → Set ℕ, (∀ n, (C n).Finite) ∧ (∀ n, C n ⊆ U n) ∧ (⋃ n, C n) ∉ J := by
  constructor
  · intro h U hd hu
    obtain ⟨H, hh, hf⟩ := h U hd hu
    let C n := U n ∩ insert n (H \ U (n + 1))
    refine ⟨C, fun n ↦ ((hf (n + 1)).insert n).subset inter_subset_right,
      fun n ↦ inter_subset_left, fun he ↦ hh (hj.lower ?_ (hj.union he (hj.finite (hf 0))))⟩
    intro i hi
    by_cases hm : i ∈ U 0
    · left
      by_contra hn
      have hs (n) : i ∈ U n := by
        induction n with
        | zero => exact hm
        | succ n ih =>
          exact by_contra fun ht ↦ hn (mem_iUnion.mpr ⟨n, ih, mem_insert_of_mem _ ⟨hi, ht⟩⟩)
      exact hn (mem_iUnion.mpr ⟨i, hs i, mem_insert _ _⟩)
    exact .inr ⟨hi, hm⟩
  intro h U hd hu
  obtain ⟨C, hc, hs, he⟩ := h U hd hu
  refine ⟨_, he, fun n ↦ ((finite_Iio n).biUnion fun j _ ↦ hc j).subset ?_⟩
  rintro i ⟨hi, hn⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hi
  exact mem_iUnion₂.mpr ⟨j, lt_of_not_ge fun h ↦ hn (hd h (hs j hj)), hj⟩

/-- Compact families of small sets miss some finite part of any positive set. -/
theorem finite_witness (hj : Law J) {K : Set (ℕ → Bool)} (hk : IsCompact K)
    (hs : K ⊆ codes J) {U : Set ℕ} (hu : U ∉ J) :
    ∃ C ⊆ U, C.Finite ∧ ∀ z ∈ K, ¬ C ⊆ decode z := by
  let V (i : ℕ) := {z : ℕ → Bool | z i ≠ true}
  have ho (i) : IsOpen (V i) := (isClosed_eq (continuous_apply i) continuous_const).isOpen_compl
  have hc : K ⊆ ⋃ i ∈ U, V i := by
    intro z hz
    by_contra hn
    exact hu (hj.lower (fun i hi ↦ by_contra fun he ↦
      hn (mem_iUnion₂.mpr ⟨i, hi, he⟩)) (hs hz))
  obtain ⟨C, hC, hf, ha⟩ := hk.elim_finite_subcover_image (fun i _ ↦ ho i) hc
  refine ⟨C, hC, hf, fun z hz hd ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (ha hz)
  exact he (hd hi)

/-- Every Fσ timing ideal has positive pseudointersections. -/
theorem pPlus_of_sigmaCompact (hj : Law J) (h : IsSigmaCompact (codes J)) : PPlus J := by
  classical
  obtain ⟨K, hk, he⟩ := h
  rw [pPlus_iff hj]
  intro U _ hu
  have hs (n) : K n ⊆ codes J := (subset_iUnion K n).trans he.subset
  choose C hC hf hw using fun n ↦ finite_witness hj (hk n) (hs n) (hu n)
  refine ⟨C, hf, hC, fun hm ↦ ?_⟩
  let z (i) := decide (i ∈ ⋃ n, C n)
  have hz : decode z = ⋃ n, C n := by
    ext i
    exact decide_eq_true_iff
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset
    (show z ∈ codes J from show decode z ∈ J by rwa [hz]))
  exact hw n z hn ((subset_iUnion C n).trans hz.symm.subset)

end TopologyByExample.Alpha.Timing
