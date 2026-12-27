/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Support

/-!
# The induced collapse of the record order

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record

variable {L : Type} [LinearOrder L] {s : Set L} {g : L → L} {d a : L}

theorem Compression.records (h : Compression g s (Iio d)) :
    Compression (shrink g) (support s) (Iio (mark d)) := by
  refine ⟨h.shrink_strict, ?_, ?_, IsLowerSet.Iio _⟩
  · intro x hx
    induction x using cases_record with
    | hb => simp
    | hm a k l hl =>
      obtain ⟨ha, hs⟩ := make_mem_support.mp hx
      rw [h.shrink_make ha hl hs]
      exact lt_mark_iff.mpr (WithBot.coe_lt_coe.mpr (h.maps ha))
  · intro y hy
    induction y using cases_record with
    | hb c => exact ⟨base c, base_mem_support _, shrink_base _ _⟩
    | hm b k l hl =>
      obtain ⟨a, ha, rfl⟩ := h.surj (WithBot.coe_lt_coe.mp (lt_mark_iff.mp hy))
      obtain ⟨r, hr, rfl⟩ := list_preimage (fun i hi ↦ (h.below ha).surj (hl i hi))
      have hs := hr.mono inter_subset_left
      have ht := hr.mono inter_subset_right
      exact ⟨make a k r ht, make_mem_support.mpr ⟨ha, hs⟩, h.shrink_make ha ht hs k⟩

theorem Compression.records_below (h : Compression g s (Iio d)) (ha : a ∈ s) :
    Compression (shrink g) (support s ∩ Iio (mark a)) (Iio (mark (g a))) := by
  rw [← shrink_mark]
  exact h.records.below (mark_mem_support.mpr ha)

theorem support_below (hs : s ⊆ Iio d) : support s ⊆ Iio (mark d) := by
  intro x hx
  induction x using cases_record with
  | hb => simp
  | hm a k l hl =>
    exact lt_mark_iff.mpr (WithBot.coe_lt_coe.mpr (hs (make_mem_support.mp hx).1))

theorem below_support (hs : Iio d ⊆ s) : Iio (mark d) ⊆ support s := by
  intro x hx a ha
  exact hs (mark_lt_mark.mp (points_below hx (mark a) (List.mem_map_of_mem ha)))

end TopologyByExample.Approachability
