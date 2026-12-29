/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Star.Ball
public import TopologyByExample.Theorems.PL.Realization.Radial
import TopologyByExample.Theorems.PL.Realization.Deletion

/-!
# Closed stars with spherical links

The realization of a cone on a sphere is a closed ball. Radial coordinates
identify the link of a vertex with the unit sphere and take the barycentric
weight at that vertex to one minus the distance from the center.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.PL

open scoped unitInterval

variable {V E : Type*} [Fintype V] [DecidableEq V]
  [NormedAddCommGroup E] [NormedSpace ℝ E] {K : PreAbstractSimplicialComplex V} {v : V}

/-- A prescribed identification of the base complex with the unit sphere
extends over the entire cone, carrying each ray to the corresponding radius. -/
theorem cone_homeomorph_closedBall (hv : {v} ∉ K)
    (e : Realization K ≃ₜ sphere (0 : E) 1) :
    ∃ f : Realization (cone K v) ≃ₜ closedBall (0 : E) 1,
      (∀ x, ‖(f x).val‖ = 1 - x.val v) ∧
      ∀ t x, (f (coneRay K v (t, x))).val = t.val • (e x).val := by
  refine extend_sphere_over_rays e (coneApex K v) (coneRay K v) (fun x ↦ 1 - x.val v)
    (continuous_coneRay _ _) ?_ (fun t x ↦ ?_) (coneRay_zero _)
    (fun _ ht _ _ he ↦ (coneRay_inj hv ht he).2) (fun x ↦ ?_)
  · rw [coneApex_val, ite_eq_left rfl, sub_self]
  · rw [coneRay_val_self hv, sub_sub_cancel]
  · rcases (x.le_one v).eq_or_lt with h | h
    · exact Or.inl (eq_coneApex x h)
    obtain ⟨t, y, _, he⟩ := exists_coneRay x h
    exact Or.inr ⟨t, y, he⟩

omit [Fintype V] in
/-- A vertex link is a subcomplex of the closed star. -/
theorem link_le_closedStar (K : PreAbstractSimplicialComplex V) (v : V) :
    link K {v} ≤ closedStar K v := by
  rw [← deletion_inf_closedStar]
  exact inf_le_right

/-- The link in a closed star consists of the points with zero weight at the center. -/
theorem mem_range_link_closedStar (x : Realization (closedStar K v)) :
    x ∈ range (incl (link_le_closedStar K v)) ↔ x.val v = 0 := by
  rw [mem_range_incl, mem_link_singleton, and_iff_right x.support_nonempty,
    and_iff_left x.support_mem.2, x.notMem_support_iff]

/-- The closed star of a vertex with spherical link is a closed ball,
with the given homeomorphism on its boundary. -/
theorem closedStar_homeomorph_closedBall (hv : {v} ∈ K)
    (e : Realization (link K {v}) ≃ₜ sphere (0 : E) 1) :
    ∃ f : Realization (closedStar K v) ≃ₜ closedBall (0 : E) 1,
      (∀ x, ‖(f x).val‖ = 1 - x.val v) ∧
      ∀ y, (f (incl (link_le_closedStar K v) y)).val = (e y).val := by
  suffices ∀ h : link K {v} ≤ closedStar K v,
      ∃ f : Realization (closedStar K v) ≃ₜ closedBall (0 : E) 1,
        (∀ x, ‖(f x).val‖ = 1 - x.val v) ∧
        ∀ y, (f (incl h y)).val = (e y).val from this _
  rw [closedStar_eq_cone_link hv]
  intro h
  obtain ⟨f, hn, hr⟩ := cone_homeomorph_closedBall (link_omits_vertex K v) e
  refine ⟨f, hn, fun y ↦ ?_⟩
  simpa only [coneRay_one, show (1 : I).val = 1 from rfl, one_smul] using hr 1 y

omit [NormedSpace ℝ E] in
/-- A radial homeomorphism takes precisely the points of the link to the sphere. -/
theorem mem_sphere_iff_mem_link
    (f : Realization (closedStar K v) ≃ₜ closedBall (0 : E) 1)
    (hn : ∀ x, ‖(f x).val‖ = 1 - x.val v) (x : Realization (closedStar K v)) :
    (f x).val ∈ sphere (0 : E) 1 ↔ x ∈ range (incl (link_le_closedStar K v)) := by
  rw [mem_sphere_zero_iff_norm, hn, mem_range_link_closedStar, sub_eq_self]

end TopologyByExample.PL
