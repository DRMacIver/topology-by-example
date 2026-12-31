/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPlane
public import TopologyByExample.Theorems.FixedPointIsotopyChart
import TopologyByExample.Theorems.FixedPointControl
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Avoidance in a manifold chart

A target map need not send a chart into itself. Extend inverse coordinates
from the closed ball to the whole space. A coincidence with a local isotopy
inside the ball would then be a coincidence with the extended target in
coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

/-- Extend a region on which an isotopy ends without fixed points by any set
admitting local avoidance of prescribed continuous maps. -/
theorem IsotopyAvoidable.extend_motion {X : Type*} [MetricSpace X] {K P : Set X}
    (h : IsotopyAvoidable K) (hP : IsCompact P)
    (F : Isotopy X) (hF : ∀ x ∈ P, F.map 1 x ≠ x) :
    ∃ G : Isotopy X, ∀ x ∈ P ∪ K, G.map 1 x ≠ x := by
  have hf : ∀ x ∈ P, (F.map 1).symm x ≠ x := fun x hx he ↦
    hF x hx ((F.map 1).symm_apply_eq.mp he).symm
  obtain ⟨a, ha, hgap⟩ := displacement_gap hP (F.map 1).symm.continuous hf
  obtain ⟨H, -, hd, hm⟩ := h isOpen_univ (subset_univ K) (F.map 1).symm.continuous ha
  refine ⟨H.trans F, fun x hx he ↦ ?_⟩
  have he' : H.map 1 x = (F.map 1).symm x := (F.map 1).eq_symm_apply.mpr he
  rcases hx with hx | hx
  · have hdx := hd 1 x
    rw [he'] at hdx
    exact hdx.not_ge (hgap x hx)
  · exact hm x hx he'

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => Fin m → ℝ

/-- Avoid a prescribed ambient map on the image of a compact set in finitely
many coordinate hyperplanes within the unit ball of a chart. -/
theorem avoid_onFaces_chart {e : V → X} (he : IsOpenEmbedding e)
    {K : Set (V)} (hK : IsCompact K) (hF : OnFaces K) (hsub : K ⊆ ball 0 1) :
    IsotopyAvoidable (e '' K) := by
  intro U hU hs f hf ε hε
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 1)
  obtain ⟨δ, hδ, hd⟩ := ambient_control he hε
  let W := ball (0 : V) 1 ∩ e ⁻¹' U
  have hW : IsOpen W := isOpen_ball.inter (hU.preimage he.continuous)
  have hKW : K ⊆ W := fun x hx ↦ ⟨hsub hx, hs (mem_image_of_mem _ hx)⟩
  let g := w ∘ f ∘ e
  have hg : Continuous g := w.continuous.comp (hf.comp he.continuous)
  obtain ⟨H, hfix, hnear, hmove⟩ := avoid_onFaces hK hF hW hKW hg hδ
  have hball (t) (x) (hx : x ∉ ball (0 : V) 1) := hfix t x (fun h ↦ hx h.1)
  obtain ⟨G, hG, hG'⟩ := extend_chart_isotopy he H hball
  refine ⟨G, fun t x hx ↦ ?_, fun t x ↦ ?_, ?_⟩
  · by_cases hy : x ∈ e '' ball 0 1
    · obtain ⟨y, -, rfl⟩ := hy
      rw [hG, hfix t y (fun h ↦ hx h.2)]
    · exact hG' _ x hy
  · by_cases hy : x ∈ e '' ball 0 1
    · obtain ⟨y, hy, rfl⟩ := hy
      rw [hG]
      exact hd y _ (mem_ball_zero_iff.mp hy).le ((dist_eq_norm _ _).symm.trans_lt (hnear t y))
    · rw [hG' t x hy, dist_self]
      exact hε
  · rintro _ ⟨y, hy, rfl⟩ heq
    rw [hG] at heq
    have hy' : H.map 1 y ∈ ball 0 1 := by
      by_contra h
      have he' : H.map 1 y = y := (H.map 1).injective (hball 1 _ h)
      exact h (he'.symm ▸ hsub hy)
    exact hmove y hy ((hw _ (ball_subset_closedBall hy')).symm.trans (congrArg w heq))

assert_standard_axioms avoid_onFaces_chart

end TopologyByExample.FixedPointIndex
