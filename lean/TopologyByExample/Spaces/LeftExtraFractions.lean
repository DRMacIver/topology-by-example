/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionVanMill
public import TopologyByExample.Spaces.LeftDeletionTopology

/-!
# Finite families covering most of a dyadic window

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

open MeasureTheory TopologyByExample.LeftDeletion.Dyadic
open scoped ENNReal

variable {I : Rule}

/-- Finite selections cover more than half of a given window. -/
theorem large_selection (U : ℝ → Set (Line I))
    (ho : ∀ t < 0, IsOpen (U t) ∧ (⟨t⟩ : Line I) ∈ U t) (n : ℕ) :
    ∃ S : Finset ℝ, (↑S : Set ℝ) ⊆ window 0 n ∧
      1 / 2 < (2 : ℝ≥0∞) ^ n * volume
        ({t | ∃ y ∈ S, (⟨t⟩ : Line I) ∈ U y} ∩ window 0 n) := by
  classical
  let W := window 0 n
  have : Nonempty W := ⟨⟨0 - radius n, le_rfl, sub_lt_self _ (radius_pos _)⟩⟩
  obtain ⟨g, hg⟩ := eq_open_union_nat (fun t : W ↦ U t) (fun t ↦ (ho t t.property.2).1)
  let A (j : ℕ) := {t | (⟨t⟩ : Line I) ∈ U (g j)} ∩ W
  have he : (⋃ j, A j) = window 0 n := by
    refine Subset.antisymm (iUnion_subset fun _ ↦ inter_subset_right) fun t ht ↦ ?_
    have hm : (⟨t⟩ : Line I) ∈ ⋃ j, U (g j) := by
      rw [hg]
      exact mem_iUnion.mpr ⟨⟨t, ht⟩, (ho t ht.2).2⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hm
    exact mem_iUnion.mpr ⟨j, hj, ht⟩
  have hh : 1 / 2 < (2 : ℝ≥0∞) ^ n * volume (⋃ j, A j) := by
    rw [he, volume_window]
    norm_num
  rw [measure_iUnion_eq_iSup_accumulate, ENNReal.mul_iSup, lt_iSup_iff] at hh
  obtain ⟨k, hk⟩ := hh
  let S := (Finset.Iic k).image (fun j ↦ (g j).val)
  refine ⟨S, ?_, hk.trans_le (mul_le_mul_right (measure_mono ?_) _)⟩
  · intro t ht
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp ht
    exact (g j).property
  intro t ht
  obtain ⟨j, hj, h₁, h₂⟩ := mem_accumulate.mp ht
  exact ⟨⟨_, Finset.mem_image.mpr ⟨j, Finset.mem_Iic.mpr hj, rfl⟩, h₁⟩, h₂⟩

end TopologyByExample.LeftDeletion.Line
