/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Ideal
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal

/-!
# Positive sets for the finite-weight ideal

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

open Filter Topology
open scoped ENNReal NNReal

variable {X : Type*} (w : X → ℝ≥0)

/-- Weight with infinite total allowed. Point weights are finite and may vanish. -/
noncomputable def weight (A : Set X) : ℝ≥0∞ := ∑' x : A, (w x : ℝ≥0∞)

theorem weight_mono : Monotone (weight w) :=
  fun _ _ h ↦ tsum_mono_subtype (fun x ↦ (w x : ℝ≥0∞)) h

theorem weight_finite {A : Set X} (ha : A.Finite) : weight w A ≠ ∞ := by
  let := ha.fintype
  rw [weight, tsum_fintype]
  exact ENNReal.sum_ne_top.mpr fun _ _ ↦ ENNReal.coe_ne_top

/-- Remove finitely many terms to make the remaining weight arbitrarily small. -/
theorem trim {A : Set X} (ha : weight w A ≠ ∞) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ B ⊆ A, (A \ B).Finite ∧ weight w B < ε := by
  have h := ENNReal.tendsto_tsum_compl_atTop_zero
    (f := fun x : A ↦ (w x : ℝ≥0∞)) ha
  obtain ⟨t, ht⟩ := (h.eventually (gt_mem_nhds hε)).exists
  let B := Subtype.val '' ((t : Set A)ᶜ)
  refine ⟨B, image_subset_iff.mpr (fun x _ ↦ x.property),
    (t.finite_toSet.image Subtype.val).subset ?_, ?_⟩
  · rintro x ⟨hx, hn⟩
    exact ⟨⟨x, hx⟩, Classical.byContradiction fun he ↦ hn ⟨⟨x, hx⟩, he, rfl⟩, rfl⟩
  · exact lt_of_le_of_lt
      (tsum_image_le_tsum_comp (fun x ↦ (w x : ℝ≥0∞)) Subtype.val (t : Set A)ᶜ) ht

/-- Finitely many terms witness the crossing of every finite threshold. -/
theorem weight_eq_top_iff (A : Set X) :
    weight w A = ∞ ↔ ∀ n : ℕ, ∃ F ⊆ A, F.Finite ∧ (n : ℝ≥0∞) < weight w F := by
  constructor
  · intro h n
    have hn : (n : ℝ≥0∞) < weight w A := h.symm ▸ ENNReal.natCast_lt_top n
    rw [weight, tsum_eq_iSup_sum, lt_iSup_iff] at hn
    obtain ⟨t, ht⟩ := hn
    let F := Subtype.val '' (t : Set A)
    refine ⟨F, image_subset_iff.mpr (fun x _ ↦ x.property), t.finite_toSet.image _, ?_⟩
    let e : ↥(t : Set A) → F := fun x ↦ ⟨x.val.val, x.val, x.property, rfl⟩
    have he : Function.Injective e := fun _ _ h ↦
      Subtype.ext (Subtype.ext (congrArg (fun x : F ↦ x.val) h))
    have hs := tsum_comp_le_tsum_of_injective he (fun x : F ↦ (w x : ℝ≥0∞))
    apply lt_of_lt_of_le _ hs
    rw [← Finset.tsum_subtype t (fun x : A ↦ (w x : ℝ≥0∞))] at ht
    exact ht
  · intro h
    apply top_unique
    rw [← ENNReal.iSup_natCast]
    refine iSup_le fun n ↦ ?_
    obtain ⟨F, hf, _, ht⟩ := h n
    exact ht.le.trans (weight_mono w hf)

/-- Sets of finite total weight form an Fσ P-ideal. -/
noncomputable def weightIdeal : Ideal X where
  small A := weight w A ≠ ∞
  lower := fun _ _ h hb ↦ (lt_of_le_of_lt (weight_mono w h) (lt_top_iff_ne_top.mpr hb)).ne
  union := fun A B ha hb ↦
    (lt_of_le_of_lt (tsum_union_le (fun x ↦ (w x : ℝ≥0∞)) A B)
      (lt_top_iff_ne_top.mpr (ENNReal.add_ne_top.mpr ⟨ha, hb⟩))).ne
  finite := fun _ ↦ weight_finite w
  bound := by
    intro D hd
    choose B _ hf hb using fun n ↦ trim w (hd n)
      (show (0 : ℝ≥0∞) < (2⁻¹ : ℝ≥0∞) ^ n from
        pos_iff_ne_zero.mpr (pow_ne_zero n (by simp)))
    refine ⟨⋃ n, B n, ?_, fun n ↦ (hf n).subset (sdiff_subset_sdiff_right (subset_iUnion B n))⟩
    apply ne_of_lt
    refine lt_of_le_of_lt (tsum_iUnion_le_tsum (fun x ↦ (w x : ℝ≥0∞)) B) ?_
    refine lt_of_le_of_lt (tsum_le_tsum (g := fun n : ℕ ↦ (2⁻¹ : ℝ≥0∞) ^ n)
      (fun n ↦ (hb n).le)) ?_
    rw [ENNReal.tsum_geometric_two]
    exact ENNReal.ofNat_lt_top
  tests := by
    refine ⟨fun n F ↦ (n : ℝ≥0∞) < weight w F, fun A ↦ ?_⟩
    simpa only [ne_eq, not_not] using weight_eq_top_iff w A

end TopologyByExample.WeightedRemoval
