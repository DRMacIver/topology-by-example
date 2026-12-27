/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.BaireIsolated
public import TopologyByExample.Theorems.Subspaces.Separation
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Maps and sums for completely Baire spaces

The condition is local and invariant under inducing surjections.
For locally countable spaces with locally closed singletons it
coincides with scatteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CompletelyBaire

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An inducing surjection preserves and reflects complete Baireness. -/
theorem inducing_iff {f : X → Y} (hf : IsInducing f) (hs : Surjective f) :
    CompletelyBaire X ↔ CompletelyBaire Y := by
  constructor
  · exact fun h ↦ h.image ⟨hs, hf.continuous, hf.isOpenMap (hs.range_eq.symm ▸ isOpen_univ)⟩
  intro h F hc
  obtain ⟨A, ha, rfl⟩ := hf.isClosed_iff.mp hc
  have := h _ ha
  let g := A.restrictPreimage f
  have he : IsInducing g :=
    IsInducing.subtypeVal.of_comp_iff.mp (hf.comp IsInducing.subtypeVal)
  have hs' : Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨⟨x, hy⟩, rfl⟩
  refine baireSpace_of_continuous_of_surjective he.continuous hs' ?_
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hv, rfl⟩ := he.isOpen_iff.mp ho
  exact ⟨V, hv, ⟨g x, hx⟩, Subset.rfl⟩

/-- The Kolmogorov quotient cannot change complete Baireness. -/
theorem quotient_iff : CompletelyBaire (SeparationQuotient X) ↔ CompletelyBaire X :=
  (inducing_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- A product with a nonempty partner reflects complete Baireness. -/
theorem of_prod [Nonempty Y] (h : CompletelyBaire (X × Y)) : CompletelyBaire X :=
  image h (f := Prod.fst) ⟨Prod.fst_surjective, continuous_fst, isOpenMap_fst⟩

/-- Evaluation reflects complete Baireness to the base of a power. -/
theorem of_power {ι : Type*} [Nonempty ι] (h : CompletelyBaire (ι → X)) :
    CompletelyBaire X := by
  let i := Classical.arbitrary ι
  exact image h (f := eval i) ⟨fun x ↦ ⟨fun _ ↦ x, rfl⟩, continuous_apply i, isOpenMap_eval i⟩

/-- An open cover by completely Baire subspaces suffices. -/
theorem of_open_cover (h : ∀ x : X, ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ CompletelyBaire U) :
    CompletelyBaire X := by
  intro F hf
  constructor
  intro V ho hd
  refine dense_iff_inter_open.mpr ?_
  rintro A ha ⟨x, hx⟩
  obtain ⟨U, hu, hou, hcu⟩ := h x
  let T := (Subtype.val : F → X) ⁻¹' U
  let p : T → U := fun y ↦ ⟨y.val.val, y.property⟩
  have he : IsEmbedding p :=
    IsEmbedding.subtypeVal.of_comp_iff.mp
      (show IsEmbedding ((Subtype.val : F → X) ∘ (Subtype.val : T → F)) from
        IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have hr : range p = Subtype.val ⁻¹' F := by
    ext y
    constructor
    · rintro ⟨t, rfl⟩
      exact t.val.property
    intro hy
    exact ⟨⟨⟨y.val, hy⟩, y.property⟩, rfl⟩
  have : BaireSpace T := hcu.baire_of_closedEmbedding (f := p)
    ⟨he, hr.symm ▸ hf.preimage continuous_subtypeVal⟩
  have ht : IsOpen T := hou.preimage continuous_subtypeVal
  have hv := dense_iInter_of_isOpen_nat
    (fun n ↦ (ho n).preimage (continuous_subtypeVal (p := fun z ↦ z ∈ T)))
    (fun n ↦ (hd n).preimage ht.isOpenEmbedding_subtypeVal.isOpenMap)
  obtain ⟨y, hy, hy'⟩ := hv.inter_open_nonempty _ (ha.preimage continuous_subtypeVal)
    ⟨⟨x, hu⟩, hx⟩
  exact ⟨y, hy, mem_iInter.mpr fun n ↦ mem_iInter.mp hy' n⟩

/-- A disjoint sum is completely Baire exactly when its summands are. -/
theorem sum_iff : CompletelyBaire (X ⊕ Y) ↔ CompletelyBaire X ∧ CompletelyBaire Y := by
  refine ⟨fun h ↦ ⟨h.of_closedEmbedding IsClosedEmbedding.inl,
    h.of_closedEmbedding IsClosedEmbedding.inr⟩, ?_⟩
  rintro ⟨h, k⟩
  apply of_open_cover
  rintro (x | y)
  · exact ⟨range Sum.inl, mem_range_self _, isOpen_range_inl,
      (invariant IsEmbedding.inl.toHomeomorph).mp h⟩
  exact ⟨range Sum.inr, mem_range_self _, isOpen_range_inr,
    (invariant IsEmbedding.inr.toHomeomorph).mp k⟩

/-- Complete Baireness implies scatteredness when neighbourhoods are
countable and singletons are locally closed. -/
theorem scattered [TDSpace X] [LocallyCountableSpace X] (h : CompletelyBaire X) :
    ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr ?_
  intro S hs
  have : Nonempty (closure S) := hs.closure.to_subtype
  have : BaireSpace (closure S) := h _ isClosed_closure
  have : TDSpace (closure S) := Subspaces.td IsEmbedding.subtypeVal
  have : LocallyCountableSpace (closure S) := LocallyCountableSpace.of_embedding
    IsEmbedding.subtypeVal
  obtain ⟨x, hx⟩ := TDSpace.dense_isolated_of_baire_locallyCountable.nonempty (X := closure S)
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hx
  have hxU : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U by rw [he]; exact rfl
  have hm : U ∩ S ⊆ {x.val} := by
    rintro y ⟨hy, hys⟩
    let z : closure S := ⟨y, subset_closure hys⟩
    have hz : z ∈ ({x} : Set (closure S)) := he ▸ (show z ∈ Subtype.val ⁻¹' U from hy)
    exact congrArg Subtype.val (mem_singleton_iff.mp hz)
  obtain ⟨y, hy⟩ := mem_closure_iff.mp x.property U hu hxU
  exact ⟨x, (mem_singleton_iff.mp (hm hy)) ▸ hy.2, U, hu.mem_nhds hxU, hm⟩

end TopologyByExample.CompletelyBaire
