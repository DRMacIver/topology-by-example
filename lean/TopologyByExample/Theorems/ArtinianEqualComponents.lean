/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianProductActions
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Homeomorphic open components

Identify a space with homeomorphic open components with a product of
one component and a discrete set. A fixed point for each homeomorphism
forces connectedness. If the common component is rigid and the group
is abelian, all point stabilizers are trivial.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

open RigidChainProduct

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace I]

/-- An open partition into copies of one component gives a product
with the discrete space of connected components. -/
theorem equal_components [LocallyConnectedSpace X]
    (h : ∀ x : X, Nonempty (Y ≃ₜ connectedComponent x)) :
    Nonempty (ConnectedComponents X × Y ≃ₜ X) := by
  choose x hx using ConnectedComponents.surjective_coe (α := X)
  let e (i) := (h (x i)).some
  let f : ConnectedComponents X × Y → X := fun z ↦ e z.1 z.2
  have hf (i y) : ConnectedComponents.mk (f (i, y)) = i :=
    (ConnectedComponents.coe_eq_coe'.mpr (e i y).property).trans (hx i)
  have hb : Function.Bijective f := by
    constructor
    · rintro ⟨i, y⟩ ⟨j, z⟩ he
      have hij := (hf i y).symm.trans ((congrArg ConnectedComponents.mk he).trans (hf j z))
      subst j
      exact Prod.ext rfl ((e i).injective (Subtype.ext he))
    intro z
    let i := ConnectedComponents.mk z
    have hz : z ∈ connectedComponent (x i) := ConnectedComponents.coe_eq_coe'.mp (hx i).symm
    exact ⟨(i, (e i).symm ⟨z, hz⟩), congrArg Subtype.val ((e i).apply_symm_apply _)⟩
  exact ⟨(Equiv.ofBijective f hb).toHomeomorphOfContinuousOpen
    (continuous_prod_of_discrete_left.mpr fun i ↦ continuous_subtypeVal.comp (e i).continuous)
    (isOpenMap_prod_of_discrete_left.mpr fun i ↦
      isOpen_connectedComponent.isOpenMap_subtypeVal.comp (e i).isOpenMap)⟩

/-- A space with homeomorphic open components has a fixed-point-free
homeomorphism whenever it is disconnected. -/
theorem connected_of_equal_components [LocallyConnectedSpace X]
    (h : ∀ x : X, Nonempty (Y ≃ₜ connectedComponent x)) [HomeomorphismFixedPointProperty X] :
    PreconnectedSpace X := by
  obtain ⟨e⟩ := equal_components h
  have := (Homeomorph.homeomorphismFixedPointProperty_iff e).mpr inferInstance
  have := (prod_hfpp_reflects (X := ConnectedComponents X) (Y := Y)).1
  have := discrete_hfpp_subsingleton (X := ConnectedComponents X)
  exact preconnectedSpace_iff_connectedComponent.mpr fun x ↦ eq_univ_of_forall fun y ↦
    ConnectedComponents.coe_eq_coe'.mp (Subsingleton.elim _ _)

private theorem discrete_lines [DiscreteTopology I] [PreconnectedSpace Y] :
    PreservesLines I Y := by
  intro f i y z
  have hc : Continuous fun a : Y ↦ (f (i, a)).1 :=
    (f.continuous.comp (continuous_const.prodMk continuous_id)).fst
  exact (isPreconnected_range hc).subsingleton (mem_range_self y) (mem_range_self z)

/-- On a product of a discrete set and a rigid connected space, a symmetry
commuting with all exchanges and fixing one point is the identity. -/
theorem rigid_copies [DiscreteTopology I] [PreconnectedSpace Y] [RigidSpace Y]
    [AbelianHomeomorphismGroup (I × Y)] (g : I × Y ≃ₜ I × Y) (p : I × Y)
    (h : g p = p) : g = Homeomorph.refl _ := by
  classical
  obtain ⟨i, y⟩ := p
  have hpi : (g (i, y)).1 = i := congrArg Prod.fst h
  have hline (z : Y) : g (i, z) = (i, z) :=
    Prod.ext ((discrete_lines g i z y).trans hpi)
      (congrArg (fun k : Y ≃ₜ Y ↦ k z) (RigidSpace.out (fibreOfLines discrete_lines g i y)))
  refine Homeomorph.ext fun ⟨j, z⟩ ↦ ?_
  let d : I ≃ₜ I := (Equiv.swap i j).toHomeomorphOfContinuousOpen
    continuous_of_discreteTopology (fun _ _ ↦ isOpen_discrete _)
  let t := d.prodCongr (Homeomorph.refl Y)
  have he : t (i, z) = (j, z) := Prod.ext (Equiv.swap_apply_left i j) rfl
  have e : g (t (i, z)) = t (g (i, z)) :=
    DFunLike.congr_fun (AbelianHomeomorphismGroup.out t g) _
  rw [he, hline, he] at e
  exact e

/-- For mutually homeomorphic rigid open components and an abelian group,
no point can have a nontrivial stabilizer. -/
theorem trivial_of_equal_components [LocallyConnectedSpace X] [PreconnectedSpace Y]
    [RigidSpace Y] [Nonempty X] [AbelianHomeomorphismGroup X]
    (h : ∀ x : X, Nonempty (Y ≃ₜ connectedComponent x)) : ¬ Stabilizers X := by
  obtain ⟨e⟩ := equal_components h
  have := (Homeomorph.abelianHomeomorphismGroup_iff e).mpr inferInstance
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  intro hs
  obtain ⟨f, hf, hn⟩ := hs x
  have he := rigid_copies ((e.trans f).trans e.symm) (e.symm x) (by simp [hf])
  apply hn
  refine Homeomorph.ext fun z ↦ e.symm.injective ?_
  simpa using DFunLike.congr_fun he (e.symm z)

end TopologyByExample.HomeoGroups
