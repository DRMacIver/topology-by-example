/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityRemainder
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Point-finite bases and compact point closures

In a space with a point-finite basis every point closure is compact.
Thus a point-finite basis on the one-point compactification forces the
added point to be isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.HasPointFiniteBase

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Every singleton has compact closure, with no separation hypothesis. -/
theorem compact_closure (h : HasPointFiniteBase X) (x : X) : IsCompact (closure {x}) := by
  classical
  obtain ⟨B, hb, hf⟩ := h
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  let C := {V ∈ B | x ∈ V ∧ ∃ i : ι, V ⊆ U i}
  have hc' : C.Finite := (hf x).subset fun _ hv ↦ ⟨hv.1, hv.2.1⟩
  have := hc'.to_subtype
  choose j hj using fun V : C ↦ V.property.2.2
  refine ⟨(finite_range j).toFinset, fun y hy ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hy)
  obtain ⟨V, hv, hyV, hs⟩ := hb.exists_subset_of_mem_open hi (ho i)
  obtain ⟨_, hxV, rfl⟩ := mem_closure_iff.mp hy _ (hb.isOpen hv) hyV
  let W : C := ⟨V, hv, hxV, i, hs⟩
  exact mem_iUnion₂.mpr ⟨j W, (finite_range j).mem_toFinset.mpr (mem_range_self W), hj W hyV⟩

/-- An open embedding with isolated remainder preserves a point-finite basis. -/
theorem extend_isolated (h : HasPointFiniteBase X) (hf : IsOpenEmbedding f)
    (hi : ∀ p ∉ range f, IsOpen ({p} : Set Y)) : HasPointFiniteBase Y := by
  obtain ⟨B, hb, hl⟩ := h
  refine ⟨_, BasisMultiplicity.extend (C := (fun y ↦ {y}) '' (range f)ᶜ) hf hb ?_ ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact hi p hp
  · intro p hp U hu _
    exact ⟨_, mem_image_of_mem _ hp, mem_singleton p, singleton_subset_iff.mpr hu⟩
  · intro y
    have hm : BasisMultiplicity.Limited .point .finite B := BasisMultiplicity.point_iff.mpr hl
    have hh : {U ∈ Set.image f '' B | y ∈ U}.Finite :=
      BasisMultiplicity.point_iff.mp (hm.image hf.injective) y
    refine (hh.insert {y}).subset ?_
    rintro U ⟨hu | ⟨p, _, rfl⟩, hy⟩
    · exact Or.inr ⟨hu, hy⟩
    · exact Or.inl (congrArg (fun z ↦ ({z} : Set Y)) (show p = y from Eq.symm hy))

omit [TopologicalSpace X] in
/-- An omitted point that can be separated from each old point in one direction
is isolated if a least neighbourhood exists. -/
theorem isolated_of_omitting [AlexandrovDiscrete Y] {p : Y}
    (he : (range f)ᶜ = {p})
    (hs : ∀ x : X, ∃ U : Set Y, IsOpen U ∧ p ∈ U ∧ f x ∉ U) :
    IsOpen ({p} : Set Y) := by
  have hk : nhdsKer {p} = {p} := by
    refine Subset.antisymm (fun y hy ↦ ?_) subset_nhdsKer
    rw [← he]
    rintro ⟨x, rfl⟩
    obtain ⟨U, ho, hp, hn⟩ := hs x
    exact hn (nhdsKer_minimal (singleton_subset_iff.mpr hp) ho hy)
  exact hk ▸ isOpen_nhdsKer

open OnePoint

/-- A point-finite basis in the one-point compactification forces compactness below. -/
theorem compact_of_onePoint (h : HasPointFiniteBase (OnePoint X)) : CompactSpace X := by
  have := h.alexandrov
  have hb := BasisMultiplicity.pointFinite.mpr
    ((BasisMultiplicity.pointFinite.mp h).of_isInducing isOpenEmbedding_coe.isInducing)
  have hi : IsOpen ({∞} : Set (OnePoint X)) := by
    refine isolated_of_omitting compl_range_coe fun x ↦
      ⟨((↑) '' closure ({x} : Set X) : Set (OnePoint X))ᶜ,
        isOpen_compl_image_coe.mpr ⟨isClosed_closure, hb.compact_closure x⟩,
        infty_notMem_image_coe, ?_⟩
    exact fun h' ↦ h' (mem_image_of_mem _ (subset_closure (mem_singleton x)))
  rw [isOpen_iff_of_mem (mem_singleton _), coe_preimage_infty, compl_empty] at hi
  exact ⟨hi.2⟩

/-- Compactness of the original space suffices to extend a point-finite basis. -/
theorem onePoint (h : HasPointFiniteBase X) [CompactSpace X] :
    HasPointFiniteBase (OnePoint X) := by
  apply h.extend_isolated isOpenEmbedding_coe
  intro p hp
  obtain rfl := notMem_range_coe_iff.mp hp
  rw [isOpen_iff_of_mem (mem_singleton _), coe_preimage_infty, compl_empty]
  exact ⟨isClosed_univ, isCompact_univ⟩

end TopologyByExample.HasPointFiniteBase
