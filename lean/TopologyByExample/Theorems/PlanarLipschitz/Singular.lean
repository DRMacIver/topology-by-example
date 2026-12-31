/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Variable
public import TopologyByExample.Theorems.PlanarLipschitz.Orbit
import Mathlib.Tactic.Linarith

/-!
# Expanding pairs at failures of local connectedness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- A relation admitting arbitrarily close pairs in a compact set
admits pairs in every relative neighbourhood of a single point. -/
private theorem diagonal_limit (hk : IsCompact K) (P : ℂ → ℂ → Prop)
    (h : ∀ ε > 0, ∃ x ∈ K, ∃ y ∈ K, dist x y < ε ∧ P x y) :
    ∃ z ∈ K, ∀ U ∈ 𝓝[K] z, ∃ x ∈ K ∩ U, ∃ y ∈ K ∩ U, P x y := by
  let S := {p : ℂ × ℂ | p.1 ∈ K ∧ p.2 ∈ K ∧ P p.1 p.2}
  have hs : closure S ⊆ K ×ˢ K :=
    closure_minimal (fun _ hp ↦ ⟨hp.1, hp.2.1⟩) (hk.prod hk).isClosed
  have hc := (hk.prod hk).of_isClosed_subset isClosed_closure hs
  obtain ⟨u, hu, v, hv, _, hp⟩ := h 1 zero_lt_one
  have hn : (closure S).Nonempty := ⟨(u, v), subset_closure ⟨hu, hv, hp⟩⟩
  obtain ⟨⟨z, w⟩, hz, hmin⟩ := hc.exists_isMinOn hn
    (continuous_fst.dist continuous_snd).continuousOn
  have he : z = w := by
    by_contra hne
    obtain ⟨x, hx, y, hy, hd, hp'⟩ := h _ (dist_pos.mpr hne)
    exact hd.not_ge (hmin (subset_closure (show (x, y) ∈ S from ⟨hx, hy, hp'⟩)))
  subst w
  refine ⟨z, (hs hz).1, fun U hU ↦ ?_⟩
  obtain ⟨ε, he, hu⟩ := Metric.mem_nhdsWithin_iff.mp hU
  obtain ⟨⟨x, y⟩, ⟨hx, hy, hp⟩, hd⟩ := Metric.mem_closure_iff.mp hz ε he
  rw [dist_comm, Prod.dist_eq, max_lt_iff] at hd
  exact ⟨x, ⟨hx, hu ⟨hd.1, hx⟩⟩, y, ⟨hy, hu ⟨hd.2, hy⟩⟩, hp⟩

/-- There is a point where the map expands pairs arbitrarily nearby and
where the continuum fails local connectedness both before and after
applying the map. -/
theorem singular_expansion (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ z ∈ K, (∃ b > 0, Torn K b z) ∧ (∃ c > 0, Torn K c (f z)) ∧
      ∀ U ∈ 𝓝[K] z, ∃ x ∈ K ∩ U, ∃ y ∈ K ∩ U, dist x y < dist (f x) (f y) := by
  obtain ⟨a, ha, R, hr, h⟩ := variable_expansion hk hc ho hf hm hn
  let P (x y : ℂ) := dist x y < dist (f x) (f y) ∧ Apart K a (f x) (f y)
  have hp (ε : ℝ) (he : 0 < ε) : ∃ x ∈ K, ∃ y ∈ K, dist x y < ε ∧ P x y := by
    let t := min R (ε / 2)
    obtain ⟨x, hx, y, hy, hd, hd', hsep, _⟩ := h (fun _ ↦ t)
      (fun _ _ ↦ ⟨lt_min hr (half_pos he), min_le_left _ _⟩)
    exact ⟨x, hx, y, hy, by linarith [show t ≤ ε / 2 from min_le_right _ _],
      hd.trans_le hd', hsep⟩
  obtain ⟨z, hz, hnear⟩ := diagonal_limit hk P hp
  obtain ⟨d, hd, hu⟩ := uniformContinuousOn_iff.mp
    (hk.uniformContinuousOn_of_continuous hf) _ ha
  refine ⟨z, hz, ⟨d / 2, half_pos hd, ?_⟩, ⟨a / 2, half_pos ha, ?_⟩, ?_⟩
  · rintro ⟨S, hs, hsub, hconn⟩
    obtain ⟨x, hx, y, hy, _, hsep⟩ := hnear _ hs
    refine hsep ⟨f '' S, ?_, hconn.image f (hf.mono (hsub.trans inter_subset_left)),
      mem_image_of_mem _ hx.2, mem_image_of_mem _ hy.2⟩
    rintro _ ⟨w, hw, rfl⟩
    refine ⟨hm (hsub hw).1, mem_ball.mpr (hu _ (hsub hw).1 _ hx.1 ?_)⟩
    linarith [dist_triangle_right w x z, mem_ball.mp (hsub hw).2, mem_ball.mp (hsub hx.2).2]
  · rintro ⟨S, hs, hsub, hconn⟩
    have hpre : f ⁻¹' S ∈ 𝓝[K] z := ((hf z hz).tendsto_nhdsWithin hm) hs
    obtain ⟨x, hx, y, hy, _, hsep⟩ := hnear _ hpre
    refine hsep ⟨S, fun w hw ↦ ⟨(hsub hw).1, mem_ball.mpr ?_⟩, hconn, hx.2, hy.2⟩
    linarith [dist_triangle_right w (f x) (f z), mem_ball.mp (hsub hw).2,
      mem_ball.mp (hsub hx.2).2]
  intro U hU
  obtain ⟨x, hx, y, hy, hd, _⟩ := hnear U hU
  exact ⟨x, hx, y, hy, hd⟩

/-- Local nonexpansiveness is needed only near points where the continuum
fails local connectedness at both the point and its image. -/
theorem fixed_near_singularities (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (h : ∀ z ∈ K, (∃ b > 0, Torn K b z) → (∃ c > 0, Torn K c (f z)) →
      ∃ U ∈ 𝓝[K] z, ∀ x ∈ K ∩ U, ∀ y ∈ K ∩ U, dist (f x) (f y) ≤ dist x y) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨z, hz, ht, ht', he⟩ := singular_expansion hk hc ho hf hm hn
  obtain ⟨U, hU, hsmall⟩ := h z hz ht ht'
  obtain ⟨x, hx, y, hy, hd⟩ := he U hU
  exact hd.not_ge (hsmall _ hx _ hy)

end TopologyByExample.PlanarLipschitz
