/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Obstruction
public import TopologyByExample.Theorems.PlanarLipschitz.Detour
public import TopologyByExample.Theorems.PlanarLipschitz.Propagation
import Mathlib.Tactic.Linarith

/-!
# Every small initial scale generates an escaping trace

If the generated radii stayed bounded, a common shrink would leave
the relevant image pairs joined in the smaller union. The original
balls would still cover its exterior frontier.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K W : Set ℂ} {f : ℂ → ℂ} {α β R r t : ℝ} {x y z : ℂ}

namespace Displacement

variable (D : Displacement K f) (B : Bearings D.toCarrier W)

private theorem via_join (hs : W ⊆ thickening 1 K)
    (hz : z ∈ D.exterior W) (hx : x ∈ K) (hy : y ∈ K)
    (hd : dist z x < D.R) (hj : JoinedIn (W ∩ ball (f x) D.a) (f x) (f y)) :
    B.gap (f x) (f y) z < 0 := by
  refine B.negative_of_joined (D.maps hx) (D.maps hy) D.preconnected D.sub
    (D.remote hs) hz ?_ ?_ hj
  · linarith [D.distant hx hd, D.pos]
  · rw [dist_comm]
    linarith [D.far (D.maps hx), D.large, D.scale_lt]

private theorem overlap (hr : 0 < r) (hα : 1 < α) (hβ : 1 / 2 < β)
    (hβα : 1 < β * α) (hW : W = shrunken K (Trace.occurs K f D.a r α R) β)
    (hs : W ⊆ thickening 1 K) (hz : z ∈ D.exterior W)
    (hx : x ∈ K) (hy : y ∈ K) (hx' : dist z x < D.R) (hy' : dist z y < D.R)
    (h : Trace.occurs K f D.a r α R x t) (ht : t ≤ R) (hd : dist x y < 2 * t) :
    B.gap (f x) (f y) z < 0 := by
  have hc := (D.osc _ hx _ hy (by linarith [dist_triangle_left x y z])).1
  subst W
  rcases Trace.joined D.maps hr D.pos hα hβ hβα h ht hy hd hc with hj | hj
  · exact D.via_join B hs hz hx hy hx' hj
  · rw [B.gap_comm]
    exact D.via_join B hs hz hy hx hy' hj

/-- A trace escapes any sufficiently small prescribed upper radius.
There is no Lipschitz hypothesis here. -/
theorem growth (hα : 1 < α) (hr : 0 < r) (hR : R ≤ D.R) :
    ∃ n x t, Trace K f D.a r α R n x t ∧ R < t := by
  by_contra! hn
  let P := Trace.occurs K f D.a r α R
  have hbound (x : ℂ) (t : ℝ) (h : P x t) : t ≤ R := hn _ _ _ h.choose_spec
  obtain ⟨β, hl, hu, hβα⟩ := factor hα
  let W := shrunken K P β
  have h₁ : W ⊆ thickening 1 K := shrunken_subset hu fun x _ t ht ↦
    ⟨hr.trans_le (Trace.lower ht), by
      linarith [hbound x t ht, D.radius_small, D.radius_unit, D.pos]⟩
  have h₂ : K ⊆ W := (self_subset_thickening (show 0 < r / 2 by linarith) K).trans
    (initial_shrunken hl hr fun _ hx ↦ Trace.initial hx)
  have ho : IsOpen W := open_shrunken _ _ _
  obtain ⟨B⟩ := bearings D.toCarrier ho (preconnected_shrunken D.conn h₂) h₂ h₁
  have hsub (x) (_ : x ∈ K) : balls P x ⊆ ball x D.R := by
    intro z hz
    obtain ⟨t, ht, hm⟩ := mem_iUnion₂.mp hz
    exact mem_ball.mpr ((mem_ball.mp hm).trans_le ((hbound _ _ ht).trans hR))
  have hcov (z) (hz : z ∈ frontier (D.exterior W)) : ∃ x ∈ K, z ∈ balls P x :=
    cover_closure hu hr (fun _ _ _ h ↦ Trace.lower h) (D.frontier_subset h₁ ho hz)
  obtain ⟨z, hz, x, hx, y, hy, hx', hy', hg⟩ := D.obstruction B (D.closed h₁ ho)
    (D.cobounded h₁) D.sub (fun x _ ↦ open_balls P x) hsub hcov
  have he := (D.closed h₁ ho).frontier_subset hz
  have hdx := mem_ball.mp (hsub _ hx hx')
  have hdy := mem_ball.mp (hsub _ hy hy')
  obtain ⟨t, ht, hm⟩ := mem_iUnion₂.mp hx'
  obtain ⟨s, hs, hm'⟩ := mem_iUnion₂.mp hy'
  rcases le_total s t with h | h
  · exact hg.not_gt (D.overlap B hr hα hl hβα rfl h₁ he hx hy hdx hdy ht
      (hbound _ _ ht) (by linarith [dist_triangle_left x y z, mem_ball.mp hm, mem_ball.mp hm']))
  · rw [B.gap_comm] at hg
    exact hg.not_gt (D.overlap B hr hα hl hβα rfl h₁ he hy hx hdy hdx hs
      (hbound _ _ hs) (by linarith [dist_triangle_left y x z, mem_ball.mp hm, mem_ball.mp hm']))

end Displacement

end TopologyByExample.PlanarLipschitz
