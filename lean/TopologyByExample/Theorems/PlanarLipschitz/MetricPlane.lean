/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Cells
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith

/-!
# Changing the ambient plane metric in the distance-threshold criterion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {X : Type*} [MetricSpace X] {K : Set X} {f : X → X}

/-- On a metric plane with connected balls and approximate midpoints,
preserving strict distance thresholds at arbitrarily small scales is
enough. In particular this applies in any geodesic metric on the plane. -/
theorem fixed_metric_plane (e : X ≃ₜ ℂ)
    (hb : ∀ x : X, ∀ r > 0, IsPreconnected (ball x r))
    (hmid : ∀ x y : X, ∀ r > 0, dist x y < 2 * r → (ball x r ∩ ball y r).Nonempty)
    (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ) (hm : MapsTo f K K)
    (h : ∀ R > 0, ∃ d > 0, d ≤ R ∧
      ∀ x ∈ K, ∀ y ∈ K, dist x y < d → dist (f x) (f y) < d) :
    ∃ x ∈ K, f x = x := by
  have hf : ContinuousOn f K := by
    intro x hx
    refine Metric.continuousWithinAt_iff.mpr fun ε hε ↦ ?_
    obtain ⟨d, hd, hd', hclose⟩ := h ε hε
    exact ⟨d, hd, fun _ hy hxy ↦ (hclose _ hy _ hx hxy).trans_le hd'⟩
  have hs : MapsTo e.symm (e '' K) K := by
    rintro _ ⟨x, hx, rfl⟩
    rwa [e.symm_apply_apply]
  let g := e ∘ f ∘ e.symm
  have hg : ContinuousOn g (e '' K) := e.continuous.comp_continuousOn
    (hf.comp e.symm.continuous.continuousOn hs)
  have hm' : MapsTo g (e '' K) (e '' K) := fun _ hz ↦ mem_image_of_mem e (hm (hs hz))
  have ho' : IsConnected (e '' K)ᶜ := by
    rw [← e.image_compl]
    exact ho.image _ e.continuous.continuousOn
  suffices ht : ∃ z ∈ e '' K, g z = z by
    obtain ⟨z, hz, hz'⟩ := ht
    exact ⟨_, hs hz, e.injective (hz'.trans (e.apply_symm_apply _).symm)⟩
  refine fixed_of_connected_neighbourhoods (hk.image e.continuous)
    (hc.image _ e.continuous.continuousOn) ho' hg hm' ?_
  intro R hR
  obtain ⟨ε, he, hu⟩ := Metric.mem_uniformity_dist.mp
    (hk.uniformContinuousAt_of_continuousAt e (fun _ _ ↦ e.continuous.continuousAt)
      (Metric.dist_mem_uniformity hR))
  obtain ⟨d, hd, hd', hclose⟩ := h ε he
  let r := d / 2
  have hr : 0 < r := half_pos hd
  let V (z : ℂ) := e '' ball (e.symm z) r
  refine ⟨V, ?_, ?_⟩
  · intro z hz
    refine ⟨⟨_, mem_ball_self hr, e.apply_symm_apply _⟩, e.isOpenMap _ isOpen_ball,
      (hb _ _ hr).image _ e.continuous.continuousOn, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    have hx' : dist (e.symm z) x < ε := by
      rw [dist_comm]
      exact (mem_ball.mp hx).trans_le ((half_le_self hd.le).trans hd')
    have hu' : dist (e (e.symm z)) (e x) < R := hu hx' (hs hz)
    rwa [e.apply_symm_apply, dist_comm] at hu'
  intro z hz w hw hov
  obtain ⟨_, ⟨x, hx, rfl⟩, y, hy, hy'⟩ := hov
  have heq := e.injective hy'
  subst y
  have hd₁ : dist (e.symm z) (e.symm w) < d := by
    dsimp [r] at hx hy
    linarith [mem_ball.mp hx, mem_ball.mp hy, dist_triangle_left (e.symm z) (e.symm w) x]
  obtain ⟨v, hv, hv'⟩ := hmid _ _ _ hr (show dist (f (e.symm z)) (f (e.symm w)) < 2 * r by
    unfold r
    linarith [hclose _ (hs hz) _ (hs hw) hd₁])
  refine ⟨e v, ⟨v, ?_, rfl⟩, ⟨v, ?_, rfl⟩⟩
  · simpa only [g, comp_apply, e.symm_apply_apply] using hv
  simpa only [g, comp_apply, e.symm_apply_apply] using hv'

end TopologyByExample.PlanarLipschitz
