/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Model
import Mathlib.Topology.Order.AtTopBotIxx

/-!
# The vertical ending at the origin of an attached interval

The limiting behaviour of the original strip makes each central
vertical continuous all the way to the upper edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

/-- A vertical extended to height one by the origin above it. -/
def line (D : StageData) (a : PositiveIndex) (t : ℝ) : D.Space :=
  if h : t ∈ Ioo (0 : ℝ) 1 then inside D (positiveCut a, ⟨t, h⟩) else edge D a icoZero

/-- The extension agrees with the original vertical on the open interval. -/
theorem line_inside (D : StageData) (a : PositiveIndex) (t : Ioo (0 : ℝ) 1) :
    line D a t.val = inside D (positiveCut a, t) := dite_eq_left t.property

/-- The extended vertical has constant longitude. -/
theorem line_base (D : StageData) (a : PositiveIndex) (t : ℝ) :
    base (line D a t) = cut a.val := by
  unfold line
  split <;> rfl

/-- The height of every point is in the half-open interval. -/
theorem alt_mem (p : D.Space) : alt p ∈ Ioc (0 : ℝ) 1 := (down D p).2.property

include H

/-- The extension to the half-open vertical is continuous. -/
theorem Model.line_continuous (a : PositiveIndex) :
    ContinuousOn (line D a) (Ioc (0 : ℝ) 1) := by
  have hi : ContinuousOn (line D a) (Ioo (0 : ℝ) 1) := by
    rw [continuousOn_iff_continuous_domRestrict]
    have he : (Ioo (0 : ℝ) 1).domRestrict (line D a) =
        fun t ↦ inside D (positiveCut a, t) := funext (line_inside D a)
    rw [he]
    exact H.strip.continuous.comp (continuous_const.prodMk continuous_id)
  intro x hx
  rcases hx.2.eq_or_lt with rfl | hx'
  · rw [← insert_right_Ioo (zero_lt_one : (0 : ℝ) < 1)]
    apply ContinuousWithinAt.insert
    rw [ContinuousWithinAt, nhdsWithin_Ioo_eq_nhdsLT zero_lt_one,
      ← tendsto_comp_coe_Ioo_atTop zero_lt_one]
    have he : line D a 1 = edge D a icoZero := dite_eq_right (by simp)
    simp_rw [he, line_inside]
    exact H.limit a
  exact ((hi x ⟨hx.1, hx'⟩).continuousAt (isOpen_Ioo.mem_nhds ⟨hx.1, hx'⟩)).continuousWithinAt

end TopologyByExample.ChartGood
