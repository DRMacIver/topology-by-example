/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Model
public import TopologyByExample.Theorems.FixedPointCompactExtension
import TopologyByExample.Theorems.FixedPointAlexander

/-!
# Lifting a compactly supported change of coordinates

Alexander's isotopy in a large coordinate ball extends over the
ambient space. At its endpoint the displacement can be controlled
on the original, possibly much smaller, compact support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [ProperSpace E] [TietzeExtension.{0, 0} E] {e : E → X} {g : E ≃ₜ E}

/-- Extend a compactly supported motion at the end of an isotopy. -/
theorem Inside.lift (h : Inside g univ) (he : IsOpenEmbedding e) :
    ∃ F : Isotopy X, (∀ z, F.map 1 (e z) = e (g z)) ∧
      ∀ x ∉ range e, F.map 1 x = x := by
  obtain ⟨K, -, hk, hg⟩ := h
  obtain ⟨r, hr, hs⟩ := hk.isBounded.subset_ball_lt 0 0
  obtain ⟨G, hG, hG'⟩ := Isotopy.alexander hr (φ := g)
    (fun x hx ↦ hg x (fun h ↦ hx (hs h)))
  have hm : G ∈ Isotopy.supportedIn (closedBall 0 r) :=
    fun t z hz ↦ hG t z (fun h ↦ hz (ball_subset_closedBall h))
  obtain ⟨F, hF, heq⟩ := extend_compact_isotopy he (isCompact_closedBall _ _) hm
  exact ⟨F, fun z ↦ by rw [heq, hG'], fun x hx ↦ hF 1 x
    (fun ⟨y, _, he⟩ ↦ hx ⟨y, he⟩)⟩

omit [NormedSpace ℝ E] [ProperSpace E] [TietzeExtension.{0, 0} E] in
/-- Uniform displacement at the endpoint of a change in a chart. -/
theorem lift_margin (he : IsOpenEmbedding e) {K : Set E} (hk : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ (g : E ≃ₜ E) (F : X ≃ₜ X), (∀ z ∉ K, g z = z) →
      (∀ z, dist (g z) z < δ) → (∀ z, F (e z) = e (g z)) →
      (∀ x ∉ range e, F x = x) → ∀ x, dist (F x) x < ε := by
  obtain ⟨δ, hδ, hu⟩ := uniform_near_compact hk he.continuous hε
  refine ⟨δ, hδ, fun g F hg hd hF hF' x ↦ ?_⟩
  by_cases hx : x ∈ range e
  · obtain ⟨z, rfl⟩ := hx
    rw [hF]
    by_cases hz : z ∈ K
    · exact hu z hz _ (hd z)
    rw [hg z hz, dist_self]
    exact hε
  rw [hF' x hx, dist_self]
  exact hε

end TopologyByExample.FixedPointIndex.Cancellation
