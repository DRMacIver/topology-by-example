/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise

/-!
# Limit point compact R₁ spaces are collectionwise Hausdorff

In a limit point compact space every closed discrete subset is finite. In an `R₁` space any two
distinct points of a closed discrete set are topologically distinguishable and therefore have
disjoint open neighbourhoods; intersecting finitely many such neighbourhoods separates the whole
closed discrete set.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every limit point compact `R₁` space is collectionwise Hausdorff. -/
theorem collectionwiseHausdorffSpace_of_limitPointCompact_of_r1Space [R1Space X]
    (h : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CollectionwiseHausdorffSpace X := by
  classical
  refine ⟨fun D hc hd ↦ ?_⟩
  have hfin : D.Finite := by
    by_contra hinf
    obtain ⟨x, hx⟩ := h D hinf
    have hxcl : x ∈ closure D := mem_closure_iff_nhds.mpr fun W hW ↦
      let ⟨y, ⟨hyW, hyD⟩, _⟩ := accPt_iff_nhds.mp hx W hW
      ⟨y, hyW, hyD⟩
    have hxD : x ∈ D := hc.closure_eq ▸ hxcl
    obtain ⟨U, hUo, hDx⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hxD
    have hxU : x ∈ U := (hDx.ge rfl).1
    obtain ⟨y, ⟨hyU, hyD⟩, hyx⟩ := accPt_iff_nhds.mp hx U (hUo.mem_nhds hxU)
    exact hyx (mem_singleton_iff.mp (hDx.le ⟨hyU, hyD⟩))
  have hsep (i j : D) (hij : i ≠ j) :
      ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ i.val ∈ A ∧ j.val ∈ B ∧ Disjoint A B := by
    have hns : ¬ (i.val ⤳ j.val) := by
      obtain ⟨U, hUo, hDj⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd j.val j.property
      have hjU : j.val ∈ U := (hDj.ge rfl).1
      intro hs
      have hiU : i.val ∈ U := hs.mem_open hUo hjU
      exact hij (Subtype.ext (mem_singleton_iff.mp (hDj.le ⟨hiU, i.property⟩)))
    have hdisj : Disjoint (𝓝 i.val) (𝓝 j.val) :=
      (specializes_or_disjoint_nhds i.val j.val).resolve_left hns
    obtain ⟨A, ⟨hiA, hAo⟩, B, ⟨hjB, hBo⟩, hAB⟩ :=
      (nhds_basis_opens i.val).disjoint_iff (nhds_basis_opens j.val) |>.mp hdisj
    exact ⟨A, B, hAo, hBo, hiA, hjB, hAB⟩
  choose A B hAo hBo hiA hjB hAB using hsep
  have : Finite D := hfin.to_subtype
  let W (i : D) : Set X :=
    ⋂ j : {j : D // i ≠ j}, A i j.val j.property ∩ B j.val i (Ne.symm j.property)
  refine ⟨W, fun i ↦ isOpen_iInter_of_finite fun j ↦
    (hAo i j.val j.property).inter (hBo j.val i (Ne.symm j.property)),
    fun i ↦ mem_iInter.mpr fun j ↦ ⟨hiA i j.val j.property, hjB j.val i (Ne.symm j.property)⟩,
    fun i j hij ↦ disjoint_left.mpr fun x hxi hxj ↦ ?_⟩
  · have hA : x ∈ A i j hij := (mem_iInter.mp hxi ⟨j, hij⟩).1
    have hB : x ∈ B i j hij := (mem_iInter.mp hxj ⟨i, Ne.symm hij⟩).2
    exact disjoint_left.mp (hAB i j hij) hA hB

end TopologyByExample
