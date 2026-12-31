/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Collar
import Mathlib.Analysis.Convex.PathConnected

/-!
# An open star-shaped subset of the disk

Include every radius up to the start of the collar. On the open set
of selected directions continue to the end of the collar. This gives a
connected open working region without any restriction on the shape of
the set of directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}

local notation "V" => Fin m → ℝ
local notation "S" => sphere (0 : V) 1

namespace DiskAttachment

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
  (D : DiskAttachment m Y Z)

theorem disk_open {W : Set V} (ho : IsOpen W) (hs : W ⊆ ball 0 1) :
    IsOpen (D.disk '' W) := by
  let j (x : ball (0 : V) 1) := D.disk x.val
  have he : D.disk '' W = j '' (Subtype.val ⁻¹' W) := by
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hs hx⟩, hx, rfl⟩
    rintro ⟨x, hx, rfl⟩
    exact ⟨x.val, hx, rfl⟩
  rw [he]
  exact D.cell.isOpenMap _ (ho.preimage continuous_subtypeVal)

theorem disk_mem {x : V} (hx : ‖x‖ < 1) : D.disk x ∈ range D.chart := by
  rw [D.range_chart]
  exact ⟨x, mem_ball_zero_iff.mpr hx, rfl⟩

theorem radial_mem (s : S) {r : ℝ} (hr : 0 ≤ r) (hr' : r < 1) :
    D.disk (r • s.val) ∈ range D.chart := by
  apply D.disk_mem
  rw [norm_smul, Real.norm_of_nonneg hr, mem_sphere_zero_iff_norm.mp s.property, mul_one]
  exact hr'

end DiskAttachment

namespace Collar

variable [NeZero m] (C : Collar)
  (a : ContinuousMap (sphere (0 : Fin m → ℝ) 1) I)

/-- The inner ball, extended in every direction of positive depth. -/
def sector : Set (Fin m → ℝ) :=
  {x | ‖x‖ < C.stop ∧ (‖x‖ < C.start ∨ a (direction x) ≠ 0)}

theorem core_subset_sector : closedBall 0 C.core ⊆ C.sector a :=
  fun _ h ↦ ⟨(mem_closedBall_zero_iff.mp h).trans_lt (C.lt_start.trans C.lt_stop),
    Or.inl ((mem_closedBall_zero_iff.mp h).trans_lt C.lt_start)⟩

theorem sector_subset : C.sector a ⊆ ball 0 1 :=
  fun _ h ↦ mem_ball_zero_iff.mpr (h.1.trans C.lt_one)

theorem open_sector : IsOpen (C.sector a) := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  by_cases h : ‖x‖ < C.start
  · filter_upwards [continuous_norm.continuousAt.eventually (gt_mem_nhds h)] with y hy
    exact ⟨lt_trans hy C.lt_stop, Or.inl hy⟩
  have hn := norm_ne_zero_iff.mp (C.start_pos.trans_le (not_lt.mp h)).ne'
  have hc : ContinuousAt (a ∘ direction) x :=
    a.continuous.continuousAt.comp (continuousAt_direction hn)
  filter_upwards [continuous_norm.continuousAt.eventually (gt_mem_nhds hx.1),
    hc.eventually (eventually_ne_nhds (hx.2.resolve_left h))] with y hy hy'
  exact ⟨hy, Or.inr hy'⟩

theorem starConvex_sector : StarConvex ℝ 0 (C.sector a) := by
  intro x hx b c hb hc he
  rw [smul_zero, zero_add]
  have hle : ‖c • x‖ ≤ ‖x‖ := by
    rw [norm_smul, Real.norm_of_nonneg hc]
    exact mul_le_of_le_one_left (norm_nonneg _) (by linarith)
  refine ⟨hle.trans_lt hx.1, ?_⟩
  by_cases h : ‖c • x‖ < C.start
  · exact Or.inl h
  have hn : 0 < ‖c • x‖ := C.start_pos.trans_le (not_lt.mp h)
  have hn' := hn.trans_le hle
  have hpos : 0 < c := hc.lt_of_ne fun he ↦ by
    rw [← he, zero_smul, norm_zero] at hn
    exact hn.false
  have hd : direction (c • x) = direction x := by
    apply Subtype.ext
    rw [direction_val (norm_ne_zero_iff.mp hn.ne'),
      direction_val (norm_ne_zero_iff.mp hn'.ne'), NormedSpace.normalize_smul_of_pos hpos]
  exact Or.inr (hd.symm ▸ hx.2.resolve_left (fun h' ↦ h (hle.trans_lt h')))

theorem connected_sector : IsConnected (C.sector a) :=
  ((C.starConvex_sector a).isPathConnected
    (C.core_subset_sector a (mem_closedBall_self C.pos.le))).isConnected

end Collar

end TopologyByExample.FixedPointIndex
