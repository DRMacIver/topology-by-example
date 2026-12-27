/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Model
import Mathlib.Tactic.Linarith

/-!
# A stage prepared for an arbitrary tiny hole

The approximating homeomorphism can be chosen before the next square. Only an
upper bound on its radius is imposed, since every removed point is close to a
remaining point on the new boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

open OpenApproximation

theorem Square.has_rim (D : Square) : D.rim.Nonempty := by
  refine ⟨(D.c.1 + D.r, D.c.2), ?_⟩
  change dist _ D.c = D.r
  rw [dist_eq_max]
  simp [abs_of_pos D.positive, D.positive.le]

/-- Prepare the next change of coordinates with a positive tolerance for the
radius of the square subsequently to be removed. -/
theorem next {n : ℕ} (A : Stage model n) :
    ∃ (k : P ≃ₜ P) (η : ℝ), Generated k ∧ Supported (interior A.B) k ∧ 0 < η ∧
      ∀ D : Square, D.disk ⊆ interior A.B → D.r < η →
      ∃ A' : Stage model (n + 1), A'.B = A.B \ D.hole ∧ A'.H = k.trans A.H ∧ A.Follows A' := by
  obtain ⟨k, τ, hk, hs, hτ, hn⟩ := A.prepare
  have hb : Good A.B := A.good
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuousOn_iff.mp
    (hb.compact.uniformContinuousOn_of_continuous (k.trans A.H).continuous.continuousOn) τ hτ
  refine ⟨k, min τ δ / 2, hk, hs, half_pos (lt_min hτ hδ), ?_⟩
  intro D hD hr
  apply hn _ (hb.remove hD) sdiff_subset
  intro x hx
  by_cases h : x ∈ D.hole
  · obtain ⟨z, hz⟩ := D.has_rim
    have hz' := D.rim_subset hz
    have h₁ := interior_subset (hD hz')
    have h₂ : z ∉ D.hole := (show z ∈ D.disk \ D.hole by rwa [D.disk_sdiff]).2
    have hv := D.diameter (D.hole_subset h) hz'
    exact ⟨z, ⟨h₁, h₂⟩, by linarith [min_le_left τ δ],
      hd x hx z h₁ (by linarith [min_le_right τ δ])⟩
  exact ⟨x, ⟨hx, h⟩, by simpa, by simpa⟩

end TopologyByExample.CarpetPolygon
