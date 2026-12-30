/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Angles
public import TopologyByExample.Theorems.HalfLineBridges.Shared

/-!
# Alternative limits at the sides of a block

A left or right half block approaches its leaf at the low end.
An identification interval has two limits in the second circle
as well, one of them a junction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- The midpoint of the second-circle interval. -/
def knot (ij : T.leaf × T.leaf) : Space T := bridges T (block ij 0)

/-- The lower endpoint of the second-circle interval. -/
def gate (ij : T.leaf × T.leaf) : Space T := bridges T (block ij (-1))

/-- Angles on one half of an overlap, measured on the first circle. -/
def view (ij : T.leaf × T.leaf) (b : Bool) :=
  angle (side ij b) ∘ switch (other ij b)

theorem view_open (ij : T.leaf × T.leaf) (b : Bool) : IsOpenEmbedding (view T ij b) :=
  (angle_open _).comp (switch _).toHomeomorph.isOpenEmbedding

theorem view_mono (ij : T.leaf × T.leaf) (b : Bool) : StrictMono (view T ij b) :=
  (angle_mono _).comp (switch _).strictMono

theorem to_knot (ij : T.leaf × T.leaf) (b : Bool) :
    Tendsto (lift (blocks T)) (𝓝[<] (angle (side ij b) (cut (other ij b))))
      (𝓝 (knot T ij)) := by
  have he : view T ij b 0 = angle (side ij b) (cut (other ij b)) := by simp [view]
  rw [← he, ← increasing_left (view_open T ij b) (view_mono T ij b), Tendsto, map_map]
  have hc : Continuous (bridges T ∘ block ij ∘ orient b) :=
    (open_bridges T).continuous.comp ((block_embedding ij).continuous.comp (orient b).continuous)
  have h : Tendsto (bridges T ∘ block ij ∘ orient b) (𝓝[<] 0) (𝓝 (knot T ij)) := by
    simpa only [comp_apply, orient_zero, knot] using
      ((hc.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Iio 0)))
  exact h.congr' (mem_of_superset (Ioo_mem_nhdsLT (neg_one_lt_zero (R := ℝ)))
    fun _ ht ↦ overlap ij b ht)

theorem from_gate (ij : T.leaf × T.leaf) :
    Tendsto (lift (blocks T)) (𝓝[>] (angle (ij.1, true) (lower ij.2))) (𝓝 (gate T ij)) := by
  have he : view T ij false (-1) = angle (ij.1, true) (lower ij.2) := by
    simp [view, side, other]
  rw [← he, ← increasing_right (view_open T ij false) (view_mono T ij false), Tendsto, map_map]
  have hc : Continuous (bridges T ∘ block ij) :=
    (open_bridges T).continuous.comp (block_embedding ij).continuous
  have h : Tendsto (bridges T ∘ block ij) (𝓝[>] (-1)) (𝓝 (gate T ij)) :=
    (hc.tendsto (-1)).mono_left nhdsWithin_le_nhds
  exact h.congr' (mem_of_superset (Ioo_mem_nhdsGT (neg_one_lt_zero (R := ℝ)))
    fun _ ht ↦ overlap ij false ht)

theorem from_leaf (i : T.leaf) (b : Bool) :
    Tendsto (lift (blocks T)) (𝓝[>] (angle (i, b) 0)) (𝓝 (embed T i.val)) := by
  rw [← increasing_right (angle_open _) (angle_mono _), Tendsto, map_map]
  intro W hw
  obtain ⟨a, ha, hh⟩ := ((leaf_mem T i W).mp hw).2 b
  rw [mem_map]
  exact mem_of_superset (Ioo_mem_nhdsGT ha) fun t ht ↦ hh t ht

theorem knot_out (ij : T.leaf × T.leaf) : knot T ij ∉ range (blocks T) :=
  fun h ↦ zero_not_entry ij ((shared T _).mp h)

theorem leaf_out (x : X) : embed T x ∉ range (blocks T) := by
  rintro ⟨v, h⟩
  cases h

end Paths

end TopologyByExample.HalfLineBridges
