/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Products
public import TopologyByExample.Theorems.Banach.Frechet.DenseMap

/-!
# Approximating dense linear maps by product projections

An infinite-dimensional Banach space absorbs the target of any dense
linear map. Trivialize a thin tube around the graph in two ways to
write the map, up to arbitrary error, as a product projection. For
equal densities the projection is itself a near-homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

/-- A continuous linear map of dense range from an infinite-dimensional
Banach space is approximable by a product projection with a prescribed
product decomposition of the source up to homeomorphism. -/
theorem approximates_projection_of_denseRange (hi : ¬ FiniteDimensional ℝ E)
    {T : E →L[ℝ] F} (hd : DenseRange T)
    {U : Set (F × F)} (ho : IsOpen U) (hu : ∀ y, (y, y) ∈ U) :
    ∃ e : E ≃ₜ F × E, ∀ x, (T x, (e x).1) ∈ U := by
  obtain ⟨r, hr, hp, hl, hc⟩ := exists_tolerance ho hu
  have hm (y : F) : id y ∈ closure (T '' univ) := by rw [image_univ]; exact hd y
  obtain ⟨s, hs, ha⟩ := exists_approximate_lift isOpen_univ (convex_univ : Convex ℝ _)
    T continuous_id hm hr hp
  let a : E × F ≃ₜ tube T r := (radial_fst T hr hp hl).trivialization.trans
    ((translate T.continuous).subtype fun _ ↦ Iff.rfl)
  let b : F × E ≃ₜ tube T r :=
    (radial_snd T hr hs fun y ↦ (ha y).2).trivialization.trans
      (((translate hs).trans (Homeomorph.prodComm _ _)).subtype fun _ ↦ Iff.rfl)
  have hn : IsNearHomeomorphism (fun p : tube T r ↦ p.val.1) :=
    (near_fst_of_lift_density_le hi
      (lift_density_le_of_denseRange T.continuous hd)).precomp a.symm
  obtain ⟨e, he⟩ := hn.exists_approximation T.continuous hr hp
  refine ⟨e.symm.trans b.symm, fun x ↦ ?_⟩
  have h := mem_of_three_steps hl hc (show dist (T (e.symm x).val.1) (e.symm x).val.2 <
    r (e.symm x).val.2 from (e.symm x).property) (he (e.symm x))
    (show dist (e.symm x).val.2 (e.symm x).val.2 < _ by simpa using hp (e.symm x).val.2)
  rw [e.apply_symm_apply] at h
  exact h

/-- At equal densities every dense linear operator between
infinite-dimensional Banach spaces is a near-homeomorphism. -/
theorem banach_near_of_denseRange {E : Type u} {F : Type v}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    (hi : ¬ FiniteDimensional ℝ E) (hj : ¬ FiniteDimensional ℝ F)
    {T : E →L[ℝ] F} (hd : DenseRange T)
    (h : Cardinal.lift.{v} (density E) ≤ Cardinal.lift.{u} (density F)) :
    IsNearHomeomorphism T := by
  intro U hu hdg
  obtain ⟨V, hv, he, hm⟩ := Shrinking.refine_two hu hdg
  obtain ⟨e, he'⟩ := approximates_projection_of_denseRange hi hd hv he
  obtain ⟨g, hg⟩ := near_fst_of_lift_density_le hj h V hv he
  exact ⟨e.trans g, fun x ↦ hm (he' x) (hg (e x))⟩

end TopologyByExample.Banach
