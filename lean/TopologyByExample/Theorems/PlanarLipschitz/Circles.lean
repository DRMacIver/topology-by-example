/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Exterior
import Mathlib.Tactic.Linarith

/-!
# Moving radial witnesses into one common thin neighbourhood

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open unitInterval

variable {K : Set ℂ} {δ ρ : ℝ} {p w : ℂ}

/-- The open collar in which all the disjoint discs will be placed. -/
def collar (K : Set ℂ) (δ : ℝ) : Set ℂ := thickening (3 * δ) K \ K

/-- The first part of a path up to an intermediate level. -/
theorem initial_part {x : ℂ} (γ : Path w x)
    (f : ℂ → ℝ) (hf : Continuous f) {c : ℝ} (hw : c ≤ f w) (hx : f x ≤ c) :
    ∃ v ∈ range γ, f v = c ∧ ∃ T ⊆ range γ,
      IsPreconnected T ∧ w ∈ T ∧ v ∈ T ∧ ∀ z ∈ T, c ≤ f z := by
  let S := {t : I | f (γ t) ≤ c}
  have hS : IsCompact S :=
    (isClosed_le (hf.comp γ.continuous) continuous_const).isCompact
  have h₁ : (1 : I) ∈ S := by
    change f (γ 1) ≤ c
    rwa [γ.target]
  obtain ⟨u, hu, hmin⟩ := hS.exists_isMinOn ⟨1, h₁⟩ continuousOn_id
  let T := Icc (0 : I) u
  have hc : IsPreconnected T := isPreconnected_Icc
  have hz : (0 : I) ∈ T := ⟨le_rfl, bot_le⟩
  have htu : u ∈ T := ⟨bot_le, le_rfl⟩
  have hw' : c ≤ f (γ 0) := by rwa [γ.source]
  obtain ⟨v, hv, heq⟩ := hc.intermediate_value htu hz (hf.comp γ.continuous).continuousOn
    (show c ∈ Icc (f (γ u)) (f (γ 0)) from ⟨hu, hw'⟩)
  have he : v = u := le_antisymm hv.2 (hmin (show v ∈ S from heq.le))
  subst v
  refine ⟨γ u, mem_range_self _, heq, γ '' T, image_subset_range _ _,
    hc.image _ γ.continuous.continuousOn, ?_, mem_image_of_mem _ htu, ?_⟩
  · exact ⟨0, hz, γ.source⟩
  · rintro _ ⟨t, ht, rfl⟩
    by_contra! h
    have he' : t = u := le_antisymm ht.2 (hmin (show t ∈ S from h.le))
    subst t
    exact h.ne heq

/-- Follow a circle from the exterior to the continuum and stop at
distance twice the target radius. The resulting disc stays in the collar.
It is joined to the starting point while remaining clear of the continuum
and within one disc radius of the circle. -/
theorem circle_to_collar (hk : K.Nonempty) (hδ : 0 < δ) (hρ : 0 ≤ ρ)
    (hw : w ∈ sphere p ρ) (hd : 2 * δ ≤ infDist w K)
    (h : ∃ z ∈ sphere p ρ, z ∈ K) :
    ∃ v ∈ sphere p ρ, ball v δ ⊆ collar K δ ∧
      ∃ T : Set ℂ, IsPreconnected T ∧ w ∈ T ∧ ball v δ ⊆ T ∧
        ∀ z ∈ T, δ ≤ infDist z K ∧ ∃ y ∈ sphere p ρ, dist z y < δ := by
  obtain ⟨x, hx, hxK⟩ := h
  obtain ⟨γ, hγ⟩ := (isPathConnected_sphere plane_rank p hρ).joinedIn _ hw _ hx
  have hs : range γ ⊆ sphere p ρ := range_subset_iff.mpr hγ
  obtain ⟨v, hv, he, T, hT, hc, hw', hv', hfar⟩ := initial_part γ
    (fun y ↦ infDist y K) (continuous_infDist_pt K) hd
    (by rw [infDist_zero_of_mem hxK]; linarith)
  have hf (z : ℂ) (hz : z ∈ ball v δ) : δ ≤ infDist z K := by
    have ht := infDist_le_infDist_add_dist (s := K) (x := v) (y := z)
    rw [dist_comm] at ht
    linarith [mem_ball.mp hz]
  refine ⟨v, hs hv, ?_, T ∪ ball v δ, hc.union v hv' (mem_ball_self hδ) isPreconnected_ball,
    Or.inl hw', subset_union_right, ?_⟩
  · intro z hz
    refine ⟨(mem_thickening_iff_infDist_lt hk).mpr ?_, fun h ↦ ?_⟩
    · linarith [mem_ball.mp hz, infDist_le_infDist_add_dist (s := K) (x := z) (y := v)]
    · have hn := hf z hz
      rw [infDist_zero_of_mem h] at hn
      exact hδ.not_ge hn
  · rintro z (hz | hz)
    · exact ⟨by linarith [hfar z hz], z, hs (hT hz), by rwa [dist_self]⟩
    · exact ⟨hf z hz, v, hs hv, mem_ball.mp hz⟩

/-- On a connected set where a continuous real test does not vanish its
positive sign is preserved. -/
theorem keep_positive {T : Set ℂ} {g : ℂ → ℝ} (hc : IsPreconnected T)
    (hg : Continuous g) (hn : ∀ z ∈ T, g z ≠ 0)
    {z : ℂ} (hw : w ∈ T) (hz : z ∈ T) (h : 0 < g w) : 0 < g z := by
  by_contra! h'
  obtain ⟨v, hv, he⟩ := hc.intermediate_value hz hw hg.continuousOn
    (show (0 : ℝ) ∈ Icc (g z) (g w) from ⟨h', h.le⟩)
  exact hn _ hv he

end TopologyByExample.PlanarLipschitz
