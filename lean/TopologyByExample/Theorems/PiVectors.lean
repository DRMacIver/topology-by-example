/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PathToArc
public import Mathlib.Analysis.LocallyConvex.BalancedCoreHull
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# Arcs and contractions in real topological vector spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.RealVectorTopologySpace

variable {X : Type*} [TopologicalSpace X]

section
variable [AddCommGroup X] [Module ℝ X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

private theorem star_basis (x : X) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ StarConvex ℝ x V := by
  have h : (fun z ↦ x + z) ⁻¹' U ∈ 𝓝 (0 : X) :=
    (continuous_const.add continuous_id).continuousAt.preimage_mem_nhds (by simpa using hu)
  obtain ⟨B, ⟨hb, ho, hbal⟩, hs⟩ := (nhds_basis_open_balanced ℝ X).mem_iff.mp h
  exact ⟨_, isOpenMap_add_left x _ ho, ⟨0, mem_of_mem_nhds hb, add_zero x⟩,
    image_subset_iff.mpr hs, by simpa using hbal.starConvex.add_left x⟩

private theorem star_arc {s : Set X} {x : X} (hs : StarConvex ℝ x s) (hx : x ∈ s) :
    InjectivelyPathConnectedSpace s := by
  refine ⟨fun a b hab ↦ ?_⟩
  let S : Set X := {x, a.val, b.val}
  let E := Submodule.span ℝ S
  have : FiniteDimensional ℝ E := FiniteDimensional.span_of_finite ℝ
    (show S.Finite from by simp [S])
  let e := (Module.finBasis ℝ E).equivFun.symm
  let f := E.subtype.comp e.toLinearMap
  have hf : Continuous f := f.continuous_of_finiteDimensional
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  have lift (z : X) (hz : z ∈ S) : ∃ w, f w = z :=
    ⟨e.symm ⟨z, Submodule.subset_span hz⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩
  obtain ⟨u, hu⟩ := lift x (by simp [S])
  obtain ⟨v, hv⟩ := lift a (by simp [S])
  obtain ⟨w, hw⟩ := lift b (by simp [S])
  let T := f ⁻¹' s
  have ht : StarConvex ℝ u T := StarConvex.linear_preimage f (by rwa [hu])
  have : PathConnectedSpace T := isPathConnected_iff_pathConnectedSpace.mp
    (ht.isPathConnected (show f u ∈ s by rwa [hu]))
  have : InjectivelyPathConnectedSpace T := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  let g : T → s := fun z ↦ ⟨f z, z.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hj : Function.Injective g := fun p q h ↦
    Subtype.ext (hi (congrArg (fun z : s ↦ z.val) h))
  let v' : T := ⟨v, show f v ∈ s by rw [hv]; exact a.property⟩
  let w' : T := ⟨w, show f w ∈ s by rw [hw]; exact b.property⟩
  have ha : g v' = a := Subtype.ext hv
  have hb : g w' = b := Subtype.ext hw
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path v' w'
    (fun h ↦ hab (ha.symm.trans ((congrArg g h).trans hb)))
  exact ⟨(p.map hg).cast ha.symm hb.symm, hj.comp hp⟩

end

/-- Translates of open balanced neighbourhoods contract to their centres. -/
theorem local_contractible [h : RealVectorTopologySpace X] :
    LocalHomotopy.LocalContractible X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  intro x U hu
  obtain ⟨V, ho, hx, hV, hc⟩ := star_basis x hu
  exact ⟨V, ho.mem_nhds hx, ho, hV, hc.contractibleSpace ⟨x, hx⟩⟩

/-- The finite-dimensional span of two points and a centre suffices to find an arc. -/
theorem local_arc [h : RealVectorTopologySpace X] : LocallyInjectivelyPathConnectedSpace X := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  refine ⟨fun x U ho hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hV, hc⟩ := star_basis x (ho.mem_nhds hx)
  exact ⟨V, hv, hxv, hV, star_arc hc hxv⟩

private theorem transport [IndiscreteTopology X] {E : Type*} [AddCommGroup E] [Module ℝ E]
    (e : X ≃ E) : RealVectorTopologySpace X := by
  let : AddCommGroup X := e.addCommGroup
  let : Module ℝ X := e.addEquiv.module ℝ
  have ht : IsTopologicalAddGroup X :=
    { continuous_add := continuous_of_indiscreteTopology
      continuous_neg := continuous_of_indiscreteTopology }
  exact ⟨‹AddCommGroup X›, ‹Module ℝ X›, ht, ⟨continuous_of_indiscreteTopology⟩⟩

/-- Large indiscrete spaces carry the algebra of a free real vector space. -/
theorem of_large (h : ¬ #X < 𝔠) [IndiscreteTopology X] : RealVectorTopologySpace X := by
  have hl := le_of_not_gt h
  have : Nonempty X := Cardinal.mk_ne_zero_iff.mp (ne_of_gt (continuum_pos.trans_le hl))
  have he : #X = #(X →₀ ℝ) := by
    rw [mk_finsupp_lift_of_infinite', mk_real, lift_continuum, lift_uzero, max_eq_left hl]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  exact transport e

/-- A one-point space is a zero-dimensional real vector space. -/
theorem of_singleton [Subsingleton X] (h : ¬ IsEmpty X) : RealVectorTopologySpace X := by
  have := not_isEmpty_iff.mp h
  let : Unique X := uniqueOfSubsingleton (Classical.arbitrary X)
  exact transport (Equiv.ofUnique X (Fin 0 → ℝ))

end TopologyByExample.RealVectorTopologySpace
