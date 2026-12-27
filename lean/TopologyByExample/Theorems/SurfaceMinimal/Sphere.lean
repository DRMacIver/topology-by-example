/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Sphere
public import TopologyByExample.Theorems.SurfaceMinimal.Atlas

/-!
# The two-sphere as a surface

A stereographic chart together with its antipodal image covers
the sphere. This also gives the required charts on the one-point
compactification of the coordinate plane.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

open OnePoint

local notation "S²" => Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

theorem sphere : Surface S² := by
  let e := onePointEquivSphereOfFinrankEq (ι := Fin 3) (V := Plane) (by simp)
  let f : Plane → S² := e ∘ OnePoint.some
  have hf : IsOpenEmbedding f := e.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe
  have hr : ∀ x, x ≠ e ∞ → x ∈ range f := by
    intro x hx
    obtain ⟨y, rfl⟩ := e.surjective x
    obtain ⟨p, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (mt (congrArg e) hx)
    exact ⟨p, rfl⟩
  apply Surface.of_planes
  intro x
  by_cases h : x = e ∞
  · have hn : -x ≠ x := by
      intro he
      have h' : -x.val = x.val := congrArg Subtype.val he
      apply ne_zero_of_mem_unit_sphere x
      ext i
      exact neg_eq_self.mp (show -x.val i = x.val i from congrArg (· i) h')
    obtain ⟨p, hp⟩ := hr (-x) (by rw [← h]; exact hn)
    refine ⟨_, ((Homeomorph.neg S²).isOpenEmbedding.comp hf).isLocalHomeomorph, p, ?_⟩
    change -(f p) = x
    rw [hp, neg_neg]
  exact ⟨f, hf.isLocalHomeomorph, hr _ h⟩

theorem onePoint_plane : Surface (OnePoint (Fin 2 → ℝ)) :=
  sphere.homeomorphic
    (onePointEquivSphereOfFinrankEq (ι := Fin 3) (V := Fin 2 → ℝ) (by simp)).symm

end
end TopologyByExample.SurfaceMinimal
