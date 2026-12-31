/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Tent
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Tactic.Linarith

/-!
# A compact interval retract which is not closed

The tent function folds the left half block back onto its first
unit interval. This interval misses a point of its closure, the
centre at the end of the same half block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace SmallArcs

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf] (i : T.leaf)

theorem continuous_leaf : ContinuousAt (height T i) (embed T i.val) := by
  have hz : height T i (embed T i.val) = 0 :=
    off_axis T i (fun h ↦ axis_no_centre T i _ (image_subset_range _ _ h))
  intro U hu
  rw [hz] at hu
  have h0 : (0 : ℝ) ∈ U := mem_of_mem_nhds hu
  change height T i ⁻¹' U ∈ 𝓝 (embed T i.val)
  rw [leaf_mem]
  refine ⟨show height T i (embed T i.val) ∈ U by rwa [hz], ?_⟩
  intro b
  cases b
  · have hm : tent ⁻¹' U ∈ 𝓝 (0 : ℝ) :=
      tent_continuous.continuousAt.preimage_mem_nhds
        (by rw [tent_on (left_mem_Icc.mpr zero_le_one)]; exact hu)
    obtain ⟨l, r, ht, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp hm
    refine ⟨r, ht.2, fun t h ↦ ?_⟩
    change height T i (axis T i t) ∈ U
    rw [on_axis]
    exact hs ⟨ht.1.trans h.1, h.2⟩
  refine ⟨1, zero_lt_one, fun t h ↦ ?_⟩
  change height T i (blocks T (block (i, true) t)) ∈ U
  rw [off_axis]
  · exact h0
  rintro ⟨s, hs, he⟩
  have h' := ray_eq (X := X) (e := (i, false)) (f := (i, true))
    (show s ∈ Ioo (0 : ℝ) 4 from ⟨hs.1, by linarith [hs.2]⟩)
    (show t ∈ Ioo (0 : ℝ) 4 from ⟨h.1, by linarith [h.2]⟩) he
  cases h'.1

theorem height_continuous [TopologicalSpace X] [T1Space X] (h : Realizes T) :
    Continuous (height T i) := by
  let W := axis T i '' Ioo 0 2
  have hc : embed T ⁻¹' closure W ⊆ {i.val} := by
    refine touches T h (finite_singleton _) ?_
    rintro _ ⟨t, ht, rfl⟩ x hx
    exact cell_eq hx (Or.inr ⟨i, rfl, false, Or.inl ⟨t, ⟨ht.1, by linarith [ht.2]⟩, rfl⟩⟩)
  apply continuous_iff_continuousAt.mpr
  intro y
  by_cases hm : y ∈ closure W
  · rcases cases_cover T y with ⟨x, rfl⟩ | ha | ⟨v, rfl⟩
    · have he : x = i.val := hc hm
      rw [he]
      exact continuous_leaf T i
    · have ha' : axis T i '' Icc 0 2 ⊆ range (blocks T) := by
        rintro _ ⟨t, -, rfl⟩
        exact mem_range_self _
      obtain ⟨t, -, rfl⟩ := chart_trace (open_blocks T) (Or.inl ha')
        (isCompact_Icc.image (axis_open T i).continuous) Subset.rfl ha
        (closure_mono (image_mono Ioo_subset_Icc_self) hm)
      have he : height T i ∘ axis T i = tent := funext (on_axis T i)
      rw [ContinuousAt, ← (axis_open T i).map_nhds_eq, tendsto_map'_iff, he, on_axis]
      exact tent_continuous.continuousAt
    obtain ⟨_, hy, t, ht, rfl⟩ := mem_closure_iff.mp hm _ (open_bridges T).isOpen_range
      (mem_range_self v)
    exact (avoids T i t ht hy).elim
  have he : (fun _ ↦ (0 : ℝ)) =ᶠ[𝓝 y] height T i := by
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hm] with z hz
    exact (off_axis T i (fun h ↦ hz (subset_closure h))).symm
  exact continuousAt_const.congr he

include i in
theorem not_closed_retracts [TopologicalSpace X] [T1Space X] (h : Realizes T) :
    ¬ClosedRetracts (Space T) := by
  intro _
  let K := axis T i '' Icc 0 1
  have hc : IsClosed K := by
    refine ClosedRetracts.out K (axis T i ∘ height T i)
      ((axis_open T i).continuous.comp (height_continuous T i h))
      (fun y ↦ ⟨_, height_range T i y, rfl⟩) ?_
    rintro _ ⟨t, ht, rfl⟩
    rw [comp_apply, on_axis, tent_on ht, id_eq]
  have hn : embed T i.val ∉ K := fun h ↦ axis_no_centre T i _ (image_subset_range _ _ h)
  obtain ⟨a, ha, h'⟩ := ((leaf_mem T i _).mp (hc.isOpen_compl.mem_nhds hn)).2 false
  obtain ⟨t, ht, hs⟩ := exists_between (lt_min ha zero_lt_one)
  exact h' t ⟨ht, hs.trans_le (min_le_left _ _)⟩
    ⟨t, ⟨ht.le, hs.le.trans (min_le_right _ _)⟩, rfl⟩

end SmallArcs

end TopologyByExample.HalfLineBridges
