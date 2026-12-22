/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningRecognition
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Spaces.Sphere
import TopologyByExample.Theorems.HomeomorphismGroupBoost

/-!
# The cocountable coarsening of the sphere

The complement of a countable set of points in the plane is connected, so the
coarsening of the sphere is locally connected at the chosen point. Translations of the
plane show that its homeomorphisms have just two orbits.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.CoarseSphere

/-- The two-dimensional sphere. -/
local notation "S²" => sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

variable {p : Nonempty S² → S²}

/-- The sphere is the one-point compactification of the plane with any prescribed point
at infinity. -/
private theorem exists_model (x : S²) : ∃ e : OnePoint (ℝ × ℝ) ≃ₜ S², e OnePoint.infty = x := by
  obtain ⟨e⟩ := Sphere.nonempty_onePoint_plane_homeomorph
  obtain ⟨g, hg⟩ := PolishSpaces.sphere_homogeneous.out (e OnePoint.infty) x
  exact ⟨e.trans g, hg⟩

/-- Every homeomorphism orbit of the coarsened sphere contains one of two points. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace (CocountableAt S² p) := by
  have a : Nonempty S² := Sphere.nonempty
  obtain ⟨e, he⟩ := exists_model (p a)
  let z (b : Bool) : CocountableAt S² p := ⟨if b then p a else e ((0, 0) : ℝ × ℝ)⟩
  refine ⟨Finite.of_surjective (fun b ↦ Quotient.mk (homeoOrbitSetoid _) (z b)) fun q ↦ ?_⟩
  induction q using Quotient.inductionOn with
  | h x =>
    obtain ⟨y, hy⟩ := e.surjective x.val
    cases y with
    | infty => exact ⟨true, congrArg _ (congrArg CocountableAt.mk (he.symm.trans hy))⟩
    | coe v =>
      let f := HomeoGroups.onePointHomeoLift (Homeomorph.addRight v)
      let g : S² ≃ₜ S² := e.symm.trans (f.trans e)
      have hg : g (p a) = p a := by
        change e (f (e.symm (p a))) = p a
        rw [← he, e.symm_apply_apply]
        rfl
      refine ⟨false, Quotient.sound ⟨CocountableAt.coarsen g hg, ?_⟩⟩
      refine congrArg CocountableAt.mk (Eq.trans ?_ hy)
      change e (f (e.symm (e ((0, 0) : ℝ × ℝ)))) = _
      rw [e.symm_apply_apply]
      exact congrArg (fun w : ℝ × ℝ ↦ e w) (zero_add v)

/-- The coarsened sphere is locally connected. -/
theorem locallyConnected : LocallyConnectedSpace (CocountableAt S² p) := by
  have a : Nonempty S² := Sphere.nonempty
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  by_cases hx : x.val = p a
  · obtain ⟨W, hWU, ho, hm⟩ := mem_nhds_iff.mp hU
    obtain rfl : x = CocountableAt.mk (p a) := congrArg CocountableAt.mk hx
    refine ⟨W, ho.mem_nhds hm, ?_, hWU⟩
    obtain ⟨e, he⟩ := exists_model (p a)
    let j : ℝ × ℝ → CocountableAt S² p := fun v ↦ CocountableAt.mk (e v)
    have hj : Continuous j :=
      (CocountableAt.includeX p).continuous.comp (e.continuous.comp OnePoint.continuous_coe)
    have hi : Function.Injective j := (CocountableAt.bijective p).injective.comp
      (e.injective.comp OnePoint.coe_injective)
    have hc : (j ⁻¹' W)ᶜ.Countable :=
      (ho.2 a hm).preimage (e.injective.comp OnePoint.coe_injective)
    have hconn : IsConnected (j ⁻¹' W) := by
      simpa using hc.isConnected_compl_of_one_lt_rank (E := ℝ × ℝ)
        (by rw [← Module.finrank_eq_rank]; norm_num)
    refine (hconn.isPreconnected.image j hj.continuousOn).subset_closure
      (image_subset_iff.mpr fun _ h ↦ h) fun y hy ↦ ?_
    obtain ⟨v, hv⟩ := e.surjective y.val
    cases v with
    | coe v => exact subset_closure ⟨v, show j v ∈ W by
        rwa [show j v = y from congrArg CocountableAt.mk hv], congrArg CocountableAt.mk hv⟩
    | infty =>
      obtain rfl : y = CocountableAt.mk (p a) := congrArg CocountableAt.mk (hv.symm.trans he)
      refine mem_closure_iff.mpr fun V hV hp ↦ ?_
      have hd : (j ⁻¹' V)ᶜ.Countable :=
        (hV.2 a hp).preimage (e.injective.comp OnePoint.coe_injective)
      obtain ⟨v, hv⟩ : (j ⁻¹' W ∩ j ⁻¹' V).Nonempty := by
        by_contra hn
        refine not_countable_univ (α := ℝ × ℝ) ((hc.union hd).mono fun v _ ↦ ?_)
        exact not_and_or.mp fun h ↦ hn ⟨v, h⟩
      exact ⟨j v, hv.2, v, hv.1, rfl⟩
  · have := Sphere.locallyPathConnectedSpace
    have hn := CocountableAt.nhds_eq hx
    rw [hn, mem_map] at hU
    obtain ⟨V, hV, hc, hs⟩ :=
      locallyConnectedSpace_iff_connected_subsets.mp inferInstance x.val _ hU
    refine ⟨CocountableAt.includeX p '' V, hn ▸ image_mem_map hV,
      hc.image _ (CocountableAt.includeX p).continuous.continuousOn, image_subset_iff.mpr hs⟩

end TopologyByExample.CoarseSphere
