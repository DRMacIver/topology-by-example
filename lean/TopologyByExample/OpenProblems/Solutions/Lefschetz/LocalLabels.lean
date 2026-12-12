/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Local labels of bounded multiplicity

Pull back a cover by small balls under a self-map. A refinement of bounded
multiplicity and a Lebesgue number provide labels which take few values
near any given point. Each of these labels specifies a nearby image point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Topology Metric

namespace TopologyByExample.Lefschetz

/-- At most `D + 1` labels occur on any sufficiently small ball, and their
representatives lie close to the image of the centre. -/
public theorem label_cover {X : Type*} [MetricSpace X] [CompactSpace X] (f : C(X, X))
    {D : ℕ} (hD : CoveringDimLe X D) {ρ : ℝ} (hr : 0 < ρ) :
    ∃ (m : ℕ) (c : Fin m → X) (a : X → Fin m) (δ : ℝ), 0 < δ ∧
      ∀ x : X, (a '' ball x δ).ncard ≤ D + 1 ∧ ∀ z ∈ ball x δ, dist (c (a z)) (f x) < ρ := by
  classical
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun y ↦ f ⁻¹' ball y ρ)
    (fun _ ↦ isOpen_ball.preimage f.continuous)
    (fun x _ ↦ mem_iUnion.mpr ⟨f x, mem_ball_self hr⟩)
  let e := Fintype.equivFin s
  let c (i : Fin (Fintype.card s)) := (e.symm i).val
  have hcov : (⋃ i, f ⁻¹' ball (c i) ρ) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact mem_iUnion.mpr ⟨e ⟨y, hy⟩, by simpa [c] using hx⟩
  obtain ⟨V, ho, hv, hc, hb⟩ := hD _ (fun i ↦ f ⁻¹' ball (c i) ρ)
    (fun _ ↦ isOpen_ball.preimage f.continuous) hcov
  obtain ⟨δ, hδ, h⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho hc.ge
  choose a ha using fun z ↦ h z (mem_univ z)
  refine ⟨_, c, a, δ, hδ, fun x ↦ ?_⟩
  have hin : a '' ball x δ ⊆ {i | x ∈ V i} := by
    rintro _ ⟨z, hz, rfl⟩
    exact ha z (by rwa [mem_ball, dist_comm, ← mem_ball])
  refine ⟨(ncard_le_ncard hin).trans (hb x), fun z hz ↦ ?_⟩
  rw [dist_comm]
  exact hv (a z) (hin (mem_image_of_mem _ hz))

end TopologyByExample.Lefschetz
