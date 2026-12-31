/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Repeat
public import Mathlib.Analysis.Normed.Module.Basic
import TopologyByExample.Theorems.BrownMonotoneEngulfing
import Mathlib.Tactic.Linarith

/-!
# Simultaneous radial compression

The same radial bend about each of a separated family of centres shrinks
the closed balls to a prescribed scale. Both directions of the resulting
homeomorphism are uniformly continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex.CollarFill

open BrownMonotone

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- Change the radius of each of a separated family of closed balls,
preserving its centre and fixing the exterior of a larger family. -/
theorem compress (C : Set E) {a r R b : ℝ} (ha : 0 < a) (ha' : a < R)
    (hr : 0 < r) (hr' : r < R) (hR : R < b)
    (hC : C.Pairwise fun c d ↦ 2 * b ≤ dist c d) :
    ∃ P : E ≃ₜ E, UniformContinuous P ∧ UniformContinuous P.symm ∧
      (∀ c ∈ C, P c = c) ∧ (∀ x, (∀ c ∈ C, R ≤ dist x c) → P x = x) ∧
      ∀ c ∈ C, MapsTo P (closedBall c a) (closedBall c r) := by
  let g := radialBend (E := E) 0 a r R le_rfl ha ha' hr hr'
  have hg (x : E) (hx : R ≤ ‖x‖) : g x = x :=
    radialBend_eq_of_le_norm _ _ _ _ le_rfl ha ha' hr hr' hx
  have hs (x : E) (hx : R ≤ ‖x‖) : g.symm x = x :=
    g.symm_apply_eq.mpr (hg x hx).symm
  have hu := copies_uniform hC hR hg
  have hv := copies_uniform hC hR hs
  let P : E ≃ₜ E :=
    ⟨⟨copies C b g, copies C b g.symm, copies_left hC hR hg, copies_left hC hR hs⟩,
      hu.continuous, hv.continuous⟩
  refine ⟨P, hu, hv, ?_, fun _ hx ↦ copies_far hg hx, ?_⟩
  · intro c hc
    have h₀ : g 0 = 0 := radialMap_zero _
    change copies C b g c = c
    rw [copies_near hC hc (by rw [dist_self]; linarith), sub_self, h₀, zero_add]
  · intro c hc x hx
    replace hx := mem_closedBall.mp hx
    change copies C b g x ∈ _
    rw [copies_near hC hc (by linarith), mem_closedBall, dist_eq_norm, add_sub_cancel_right]
    exact (norm_radialBend_le_iff 0 a r R le_rfl ha ha' hr hr' _).mpr
      ((dist_eq_norm x c).symm.trans_le hx)

end TopologyByExample.FixedPointIndex.CollarFill
