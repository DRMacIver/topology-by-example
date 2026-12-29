/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Motion

/-!
# Openness and injectivity on a compact neighbourhood

The local Lipschitz estimate gives the image of each neighbourhood
filter. If two images coincide the original points are close enough
for the same chart estimate to force equality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}

theorem VectorField.move_nhds (h : VectorField w) (hp : Sheet π) (hc : ChartAt π x r)
    (hk : 0 < k) (hl : ∀ x y, dist (w x) (w y) ≤ k * dist x y)
    (ht : 0 < t) (hr : 2 * t < r) (hs : t * k < 1) :
    map (move π w t) (𝓝 x) = 𝓝 (move π w t x) := by
  let f : Pt → Pt := fun z ↦ t • w (pick π x z)
  have hf : map (fun z ↦ z + f z) (𝓝 (π x)) = 𝓝 (π x + f (π x)) := by
    refine perturb_nhds (ball_mem_nhds _ hc.pos) (mul_pos ht hk).le hs
      (fun a ha b hb ↦ ?_)
    rw [← hc.pick_dist ha hb]
    exact scale_lip hl ht _ _
  have he : move π w t =ᶠ[𝓝 x] (pick π x ∘ (fun z ↦ z + f z) ∘ π) :=
    h.motion_near hc ht hr
  obtain ⟨hu, hd⟩ := h.at_chart hc ht (by linarith)
  have hx : π x + f (π x) = π (move π w t x) := by
    unfold f
    rw [hc.pick_apply (mem_ball_self hc.pos), hu]
  rw [map_congr he, ← map_map, ← map_map, hp.map_nhds, hf, hx]
  exact hc.inverse_nhds hp (mem_ball.mpr (by linarith))

theorem VectorField.separate (h : VectorField w) (hx : ChartAt π x r)
    (hy : ChartAt π y r) (hl : ∀ x y, dist (w x) (w y) ≤ k * dist x y)
    (ht : 0 < t) (hr : 2 * t < r) (hs : t * k < 1)
    (he : move π w t x = move π w t y) : x = y := by
  obtain ⟨ha, hd⟩ := h.at_chart hx ht (by linarith)
  obtain ⟨hb, hu⟩ := h.at_chart hy ht (by linarith)
  rw [he, hb] at ha
  rw [he] at hd
  have hxy : x ∈ ball y r := mem_ball.mpr
    (by linarith [dist_triangle_left x y (move π w t y)])
  have hsub : π x - π y = t • w y - t • w x := by
    rw [sub_eq_sub_iff_add_eq_add]
    exact ha.symm.trans (add_comm ..)
  have hv := scale_lip hl ht y x
  rw [dist_eq_norm, ← hsub, ← dist_eq_norm, hy.dist_eq hxy, dist_comm y x] at hv
  by_contra hn
  exact (not_lt.mpr hv) (mul_lt_of_lt_one_left (dist_pos.mpr hn) hs)

/-- The properties of a small coordinate move on the working compactum. -/
structure SmallMove (π : X → Pt) (w : X → Pt) (K : Set X) (t : ℝ) : Prop where
  rational : Level t
  pos : 0 < t
  coord : ∀ ⦃x⦄, x ∈ K → π (move π w t x) = π x + t • w x
  bound : ∀ ⦃x⦄, x ∈ K → dist (move π w t x) x ≤ t
  nhds : ∀ ⦃x⦄, x ∈ K → map (move π w t) (𝓝 x) = 𝓝 (move π w t x)
  inj : InjOn (move π w t) K

theorem VectorField.small (h : VectorField w) (hp : Sheet π) (hc : IsCompact K) :
    ∀ᶠ t in fine, SmallMove π w K t := by
  obtain ⟨k, hk, hl⟩ := h.lip
  obtain ⟨r, hr, he⟩ := hp.uniform hc
  filter_upwards [eventually_small (half_pos hr), eventually_small (one_div_pos.mpr hk)]
    with t ht hu
  have hs := (lt_div_iff₀ hk).mp hu.2.2
  have ha : 2 * t < r := by linarith [ht.2.2]
  exact ⟨ht.1, ht.2.1, fun _ hx ↦ (h.at_chart (he _ hx) ht.2.1 (by linarith)).1,
    fun _ hx ↦ (h.at_chart (he _ hx) ht.2.1 (by linarith)).2,
    fun _ hx ↦ h.move_nhds hp (he _ hx) hk hl ht.2.1 ha hs,
    fun _ hx _ hy ↦ h.separate (he _ hx) (he _ hy) hl ht.2.1 ha hs⟩

end TopologyByExample.FixedPointIndex.Cubical
