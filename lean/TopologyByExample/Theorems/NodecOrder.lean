/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecSequences
import all TopologyByExample.Theorems.NodecSequences
public import TopologyByExample.Theorems.THalfSobriety
import all TopologyByExample.Theorems.CollectionwisePairs
public import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Tactic.TypeStar

/-!
# The specialisation preorder of a nodec space

A nonclosed singleton has a neighbourhood contained in its closure, so it
represents a maximal element of the specialisation preorder. In a T₀ space
every smaller point is closed. This gives both D-space properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- A nonclosed point represents a maximal element of the specialisation preorder. -/
theorem maximal_of_not_closed (h : NodecSpace X) {x y : X}
    (hx : ¬ IsClosed ({x} : Set X)) (hy : SpecLE x y) : SpecLE y x :=
  interior_subset (specLE_iff_forall_isOpen.mp hy _ isOpen_interior (h.interior_singleton hx))

/-- Every nonempty directed subset of a nodec space has a greatest element. -/
theorem greatest (h : NodecSpace X) {D : Set X} (hd : D.Nonempty)
    (hdir : DirectedOn SpecLE D) : ∃ x ∈ D, ∀ y ∈ D, SpecLE y x := by
  by_cases hi : ∃ x ∈ D, ¬ IsClosed ({x} : Set X)
  · obtain ⟨x, hx, hnc⟩ := hi
    refine ⟨x, hx, fun y hy ↦ ?_⟩
    obtain ⟨z, _, hxz, hyz⟩ := hdir x hx y hy
    exact hyz.trans (h.maximal_of_not_closed hnc hxz)
  push Not at hi
  obtain ⟨x, hx⟩ := hd
  refine ⟨x, hx, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
  have he : x = z := (hi z hz).closure_subset hxz
  exact he.symm ▸ hyz

/-- A T₀ nodec space is a monotone convergence space. -/
theorem dSpace [T0Space X] (h : NodecSpace X) : DSpace X := by
  refine ⟨inferInstance, fun _ hd hdir ↦ ?_⟩
  obtain ⟨x, hx, hmax⟩ := h.greatest hd hdir
  exact ⟨x, ⟨hmax, fun _ hu ↦ hu x hx⟩, subset_closure hx⟩

/-- The Scott topology of a nodec space is its Alexandrov topology. -/
theorem alexandrov_of_scott [ScottTopologySpace X] (h : NodecSpace X) :
    AlexandrovDiscrete X := by
  refine ⟨fun S hs ↦ ?_⟩
  have ht : IsSaturated (⋂₀ S) := isSaturated_sInter fun W hw ↦ IsOpen.isSaturated (hs W hw)
  refine (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr ⟨ht, ?_⟩
  intro D hd hdir s hlub hmem
  obtain ⟨x, hx, hmax⟩ := h.greatest hd hdir
  exact ⟨x, hx, isSaturated_iff_forall_specLE.mp ht s hmem x (hlub.2 x hmax)⟩

/-- In a nodec space disjoint neighbourhoods for distinct closed points suffice
for quasi-sobriety. -/
theorem quasiSober_of_closed_points (h : NodecSpace X) (hs : ∀ x y : X,
    IsClosed ({x} : Set X) → IsClosed ({y} : Set X) → x ≠ y →
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V) :
    QuasiSober X := by
  constructor
  intro F hi hc
  by_cases ho : ∃ x ∈ F, ¬ IsClosed ({x} : Set X)
  · obtain ⟨x, hx, hxo⟩ := ho
    refine ⟨x, isGenericPoint_def.mpr (Subset.antisymm
      (closure_minimal (singleton_subset_iff.mpr hx) hc) fun y hy ↦ ?_)⟩
    refine mem_closure_iff.mpr fun V hv hyv ↦ ?_
    obtain ⟨z, _, hzv, hzx⟩ := hi.2 V _ hv isOpen_interior ⟨y, hy, hyv⟩
      ⟨x, hx, h.interior_singleton hxo⟩
    exact mem_closure_iff.mp (interior_subset hzx) V hv hzv
  push Not at ho
  obtain ⟨x, hx⟩ := hi.1
  refine ⟨x, isGenericPoint_def.mpr ?_⟩
  rw [(ho x hx).closure_eq]
  refine Subset.antisymm (singleton_subset_iff.mpr hx) fun y hy ↦ ?_
  by_contra hne
  obtain ⟨U, V, hu, hv, hyu, hxv, hd⟩ := hs y x (ho y hy) (ho x hx) hne
  obtain ⟨z, _, hzu, hzv⟩ := hi.2 U V hu hv ⟨y, hy, hyu⟩ ⟨x, hx, hxv⟩
  exact disjoint_left.mp hd hzu hzv

/-- Pseudonormal nodec spaces are quasi-sober. -/
theorem quasiSober_of_pseudonormal [PseudonormalSpace X] (h : NodecSpace X) :
    QuasiSober X := by
  refine h.quasiSober_of_closed_points fun x y hx hy hne ↦ ?_
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := PseudonormalSpace.out (countable_singleton x)
    hx hy (disjoint_singleton_left.mpr hne)
  exact ⟨U, V, hu, hv, hxu rfl, hyv rfl, hd⟩

/-- Collectionwise Hausdorff nodec spaces are quasi-sober. -/
theorem quasiSober_of_collectionwiseHausdorff [CollectionwiseHausdorffSpace X]
    (h : NodecSpace X) : QuasiSober X :=
  h.quasiSober_of_closed_points fun _ _ ↦ CollectionwiseHausdorffSpace.separate

/-- Each point strictly below another is closed and nonisolated. -/
theorem closed_nonisolated [T0Space X] (h : NodecSpace X) {x y : X}
    (hy : y ∈ closure ({x} : Set X)) (hne : y ≠ x) :
    IsClosed ({y} : Set X) ∧ ¬ IsOpen ({y} : Set X) := by
  refine ⟨by_contra fun hc ↦ hne (SpecLE.antisymm hy (h.maximal_of_not_closed hc hy)), ?_⟩
  intro ho
  exact hne (mem_singleton_iff.mp (specLE_iff_forall_isOpen.mp hy _ ho rfl)).symm

/-- Every singleton closure in a T₀ nodec space contains a closed point. -/
theorem exists_closed [T0Space X] (h : NodecSpace X) (x : X) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) := by
  by_cases hc : IsClosed ({x} : Set X)
  · exact ⟨x, subset_closure (mem_singleton x), hc⟩
  obtain ⟨y, hy, hne⟩ := not_subset.mp (fun hs ↦ hc (isClosed_of_closure_subset hs))
  exact ⟨y, hy, (h.closed_nonisolated hy hne).1⟩

/-- A discrete set consisting of closed nonisolated points is closed in any nodec space. -/
theorem closed_discrete (h : NodecSpace X) {D : Set X} (hd : IsDiscrete D)
    (hc : ∀ x ∈ D, IsClosed ({x} : Set X)) (hi : ∀ x ∈ D, ¬ IsOpen ({x} : Set X)) :
    IsClosed D :=
  h.closed_discrete_of_closed_points hd hc hi

/-- Every T₀ nodec space has a closed discrete kernel for each neighbourhood assignment. -/
theorem vanDouwenD_of_t0 [T0Space X] (h : NodecSpace X) : VanDouwenDSpace X := by
  intro N hn
  let C := {x : X | IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)}
  have : T1Space C := by
    refine ⟨fun x ↦ ?_⟩
    rw [← preimage_image_eq {x} Subtype.val_injective, image_singleton]
    exact x.property.1.preimage continuous_subtypeVal
  have : TDSpace C := THalfSpace.of_t1.td
  have hs : NodecSpace C := h.of_isEmbedding IsEmbedding.subtypeVal
  obtain ⟨D, _, hd, hcov⟩ := hs.vanDouwenD (fun x ↦ Subtype.val ⁻¹' N x.val)
    (fun x ↦ ⟨(hn x).1, (hn x).2.preimage continuous_subtypeVal⟩)
  let E := Subtype.val '' D
  have he : IsDiscrete E := hd.image IsInducing.subtypeVal
  have hec : IsClosed E := by
    refine h.closed_discrete he ?_ ?_
    · rintro _ ⟨x, _, rfl⟩
      exact x.property.1
    rintro _ ⟨x, _, rfl⟩
    exact x.property.2
  let R := (⋃ x ∈ E, N x)ᶜ
  have hr : IsClosed R := (isOpen_biUnion fun x _ ↦ (hn x).2).isClosed_compl
  have hcr (x : X) (hx : x ∈ C) (hxr : x ∈ R) : False := by
    obtain ⟨d, hD, hxd⟩ := mem_iUnion₂.mp (hcov.ge (mem_univ (⟨x, hx⟩ : C)))
    exact hxr (mem_iUnion₂.mpr ⟨d, mem_image_of_mem _ hD, hxd⟩)
  have hir : IsDiscrete R := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, ?_, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    by_contra hno
    by_cases hc : IsClosed ({x} : Set X)
    · exact hcr x ⟨hc, hno⟩ hx
    obtain ⟨y, hy, hne⟩ := not_subset.mp (fun hs ↦ hc (isClosed_of_closure_subset hs))
    exact hcr y (h.closed_nonisolated hy hne) (closure_minimal (singleton_subset_iff.mpr hx) hr hy)
  refine ⟨E ∪ R, hec.union hr, he.union hir hec hr, eq_univ_of_forall fun x ↦ ?_⟩
  by_cases hx : x ∈ R
  · exact mem_biUnion (Or.inr hx) (hn x).1
  obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (not_not.mp hx)
  exact mem_biUnion (Or.inl hd) hxd

end TopologyByExample.NodecSpace
