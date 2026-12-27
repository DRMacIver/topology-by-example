/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Squares
public import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic.Linarith

/-!
# Small connected detours on a square boundary

For two points on a square boundary at distance less than the radius, radial
projection of a convex lens joins them at a cost of twice that distance. For more
distant points one may use the entire boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

variable {W D E : Square} {I J : Set Square} {x : P}

namespace Square

theorem preconnected (D : Square) : IsPreconnected D.rim := by
  apply isPreconnected_sphere
  norm_num [P]

private theorem project {z : P} (hz : z ∈ D.disk) (hne : z ≠ D.c) :
    dist (radial D.c (fun _ ↦ D.r) z) z = D.r - dist z D.c := by
  have hn := dist_pos.mpr hne
  have he (w : ℝ) : D.c + w • (z - D.c) - z = (w - 1) • (z - D.c) := by
    rw [sub_smul, one_smul]
    abel
  have h : 1 ≤ D.r / dist z D.c := (one_le_div hn).mpr hz
  rw [radial, dist_eq_norm, he, norm_smul, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr h),
    ← dist_eq_norm, sub_mul, one_mul, div_mul_cancel₀ _ hn.ne']

/-- Any pair of boundary points can be joined within twice their mutual distance
of the first point. -/
theorem bypass {y : P} (hx : x ∈ D.rim) (hy : y ∈ D.rim) :
    ∃ K : Set P, IsPreconnected K ∧ x ∈ K ∧ y ∈ K ∧ K ⊆ D.rim ∧
      ∀ z ∈ K, dist z x ≤ 2 * dist x y := by
  by_cases h : D.r ≤ dist x y
  · exact ⟨_, D.preconnected, hx, hy, Subset.rfl, fun _ hz ↦
      (D.diameter (D.rim_subset hz) (D.rim_subset hx)).trans
        (mul_le_mul_of_nonneg_left h (by norm_num))⟩
  let L := closedBall x (dist x y) ∩ D.disk
  let f := radial D.c (fun _ ↦ D.r)
  have hn (z : P) (hz : z ∈ L) : z ≠ D.c := by
    rintro rfl
    exact h ((show D.r = dist x D.c from (mem_sphere.mp hx).symm).trans_le
      ((dist_comm _ _).le.trans hz.1))
  have hc : IsPreconnected L :=
    ((convex_closedBall _ _).inter (convex_closedBall _ _)).isPreconnected
  have hf : ContinuousOn f L :=
    fun z hz ↦ (radial_continuousAt (hn z hz) continuous_const).continuousWithinAt
  refine ⟨f '' L, hc.image f hf, ⟨x, ⟨mem_closedBall_self dist_nonneg, D.rim_subset hx⟩,
    radial_fixed (mem_sphere.mp hx).symm⟩, ⟨y, ⟨(dist_comm _ _).le, D.rim_subset hy⟩,
    radial_fixed (mem_sphere.mp hy).symm⟩, ?_, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact radial_dist (f := fun _ ↦ D.r) (hn z hz) D.positive.le
  · rintro _ ⟨z, hz, rfl⟩
    have h₁ : dist z x ≤ dist x y := hz.1
    have h₂ : dist x D.c = D.r := hx
    have h₃ : dist (f z) z = D.r - dist z D.c := project hz.2 (hn z hz)
    linarith [dist_triangle (f z) z x, dist_triangle x z D.c, dist_comm x z]

end Square

end TopologyByExample.CarpetPolygon
