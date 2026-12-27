/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Coordinates

/-!
# Continuity criterion for radial formulas

A coordinate only has to be continuous where its scaling factor is
positive. In particular a parameter may be discontinuous over the
trunk, and labels may be discontinuous at either boundary height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.GateSpace

open Gate

variable {Y : Type*} [TopologicalSpace Y] {z : Y}

/-- A continuous nonnegative factor suppresses all discontinuities
of a bounded function on the zero set of that factor. -/
theorem continuousAt_mul_unit {a b : Y → ℝ} (ha : ContinuousAt a z) (hn : ∀ y, 0 ≤ a y)
    (hb : ∀ y, b y ∈ Icc 0 1) (hc : 0 < a z → ContinuousAt b z) :
    ContinuousAt (fun y ↦ a y * b y) z := by
  rcases (hn z).lt_or_eq with h | h
  · exact ha.mul (hc h)
  rw [ContinuousAt, ← h, zero_mul]
  have hs : Tendsto a (𝓝 z) (𝓝 0) := h.symm ▸ ha.tendsto
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hs
    (fun y ↦ mul_nonneg (hn y) (hb y).1) (fun y ↦ mul_le_of_le_one_right (hn y) (hb y).2)

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  [Nonempty B] {π : C(B, Parameters)}

/-- Continuity of a formula into the space from continuity of the
observable coordinates. -/
theorem continuousAt_place {f : Y → Raw π}
    (hr : ContinuousAt (fun y ↦ (f y).r) z)
    (hh : 0 < (f z).r → ContinuousAt (fun y ↦ (f y).h) z)
    (hb : 0 < (f z).r → (f z).h < 1 → ContinuousAt (fun y ↦ (f y).b) z)
    (hw : 0 < (f z).r → 0 < (f z).h → (f z).h < 1 →
      ∀ i, ContinuousAt (fun y ↦ (f y).w i) z) :
    ContinuousAt (fun y ↦ place (f y)) z := by
  rcases (f z).rad.1.lt_or_eq with hp | hp
  · have ht := hh hp
    refine IsInducing.subtypeVal.continuousAt_iff.mpr ?_
    change ContinuousAt (fun y ↦ (f y).encode) z
    unfold Raw.encode
    refine hr.prodMk ((hr.mul ht).prodMk
      ((continuousAt_pi.mpr fun j ↦ ?_).prodMk (continuousAt_pi.mpr fun i ↦ ?_)))
    · refine continuousAt_mul_unit (hr.mul (continuousAt_const.sub ht))
        (fun y ↦ mul_nonneg (f y).rad.1 (sub_nonneg.mpr (f y).ht.2))
        (fun y ↦ (coordinates B (f y).b j).property) (fun h ↦ ?_)
      have h' : (f z).h < 1 := sub_pos.mp (pos_of_mul_pos_right h hp.le)
      exact continuous_subtypeVal.continuousAt.comp ((continuous_apply j).continuousAt.comp
        (embedding_coordinates.continuous.continuousAt.comp (hb hp h')))
    · refine hr.mul (continuousAt_mul_unit (continuous_amp.continuousAt.comp ht)
        (fun y ↦ (amp_bounds (f y).ht).1) (fun y ↦ (f y).wt i) (fun h ↦ ?_))
      exact hw hp (amp_pos.mp h).1 (amp_pos.mp h).2 i
  · rw [ContinuousAt, (radius_eq_zero_iff _).mp ((radius_place _).trans hp.symm)]
    refine tendsto_apex ?_
    simp only [radius_place]
    exact hp.symm ▸ hr.tendsto

end TopologyByExample.GateSpace
