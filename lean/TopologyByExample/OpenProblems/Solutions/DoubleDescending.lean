/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.LeafBundle013
import TopologyByExample.Theorems.LeafBundle031
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.ForbiddenTriples.LocalPaths
import TopologyByExample.Spaces.BabelCube
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Descending circles with a two-point indiscrete factor

The factor rules out nonempty closed discrete subsets. Local contractions
persist, while a simply connected neighbourhood projects onto a simply
connected neighbourhood because every choice of tags is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.DoubleDescending

variable {X T : Type} [TopologicalSpace X] [TopologicalSpace T] [IndiscreteTopology T]

private theorem localProd (h : LocallyContractibleSpace X) :
    LocallyContractibleSpace (X × T) := by
  rintro ⟨x, i⟩ U hu
  obtain ⟨A, hau, ha, hx⟩ := mem_nhds_iff.mp hu
  let e : X → X × T := fun y ↦ (y, i)
  have he : Continuous e := continuous_id.prodMk continuous_const
  obtain ⟨V, hV, hv, hc⟩ := h x _ ((ha.preimage he).mem_nhds hx)
  have hs : Prod.fst ⁻¹' V ⊆ U := by
    rintro ⟨y, j⟩ hy
    have hi : Inseparable (y, j) (y, i) :=
      (Inseparable.refl y).prod (indiscrete_iff_forall_inseparable.mp ‹_› j i)
    exact hau (hi.specializes.mem_open ha (hV hy))
  refine ⟨_, hs, continuous_fst.continuousAt.preimage_mem_nhds hv, ?_⟩
  let r : C(↥(Prod.fst ⁻¹' V : Set (X × T)), V) :=
    ⟨fun z ↦ ⟨z.val.1, z.property⟩, by fun_prop⟩
  let s : C(↥(e ⁻¹' A), U) :=
    ⟨fun y ↦ ⟨e y.val, hau y.property⟩, (he.comp continuous_subtypeVal).subtype_mk _⟩
  obtain ⟨w, hw⟩ := (hc.comp_left r).comp_right s
  refine ⟨w, ContinuousMap.Homotopic.trans
    (SpecializationContractions.homotopic_of_specializes ?_) hw⟩
  intro z
  apply IsInducing.subtypeVal.specializes_iff.mp
  exact ((Inseparable.refl z.val.1).prod
    (indiscrete_iff_forall_inseparable.mp ‹_› z.val.2 i)).specializes

private theorem weakBase (i : T) (h : LocalHomotopy.WeakLocalSimple (X × T)) :
    LocalHomotopy.WeakLocalSimple X := by
  intro x
  obtain ⟨U, hu, hc⟩ := h (x, i)
  let V := Prod.fst '' U
  refine ⟨V, isOpenMap_fst.image_mem_nhds hu, ?_⟩
  have hs (v : V) : ∃ j, (v.val, j) ∈ U := by
    obtain ⟨⟨y, j⟩, hy, he⟩ := v.property
    exact ⟨j, (show y = v.val from he) ▸ hy⟩
  choose f hf using hs
  let s : C(V, U) := ⟨fun v ↦ ⟨(v.val, f v), hf v⟩,
    (continuous_subtypeVal.prodMk continuous_of_indiscreteTopology).subtype_mk _⟩
  let r : C(U, V) := ⟨fun z ↦ ⟨z.val.1, mem_image_of_mem _ z.property⟩, by fun_prop⟩
  have hr : Function.Surjective r := fun v ↦ ⟨s v, rfl⟩
  have := hr.pathConnectedSpace r.continuous
  exact Classical.byContradiction fun hn ↦
    BabelCube.not_simplyConnectedSpace_of_retract s r (fun _ ↦ rfl) hn hc

/-- TBE-OP-11475 has an affirmative answer. -/
public theorem op11475 : FrontierMined.RankedTriple0883 := by
  let T := WithTopology Bool ⊤
  exact ⟨DescendingCircles.Point × T, inferInstance,
    collectionwiseHausdorffSpace_prod_of_indiscreteTopology
      (not_subsingleton_iff_nontrivial.mpr inferInstance),
    Classical.byContradiction (ForbiddenTriples.a5_3 _ (localProd DescendingCircles.lc)),
    fun h ↦ DescendingCircles.not_weak (weakBase (Classical.arbitrary T) h)⟩

end TopologyByExample.OpenProblems.Resolved.DoubleDescending
