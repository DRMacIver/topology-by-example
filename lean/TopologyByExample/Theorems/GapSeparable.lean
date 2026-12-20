/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.Theorems.GapObstruction

/-!
# Small subspaces of wedges

On any countable set captured by one stage, all but one point are isolated
and some neighbourhood of the remaining point is almost contained in each of
its neighbourhoods. This gives an explicit countable base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

@[expose] public section

namespace TopologyByExample.FrechetGap

open Wedge

variable {ι E : Type} {L R : ι → Set E}

/-- A separable subspace of the wedge is countable, with no conditions on the families. -/
theorem countable_subspace (S : Set (Wedge L R)) [SeparableSpace S] : S.Countable := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense S
  apply ((hc.image Subtype.val).insert tip).mono
  intro x hx
  by_cases ht : tip = x
  · exact Or.inl ht.symm
  have ho : IsOpen (Subtype.val ⁻¹' {x} : Set S) :=
    (isolated ht).preimage continuous_subtypeVal
  obtain ⟨y, hy, hyd⟩ := dense_iff_inter_open.mp hd _ ho ⟨⟨x, hx⟩, rfl⟩
  exact Or.inr ⟨y, hyd, hy⟩

/-- A stage covering a subspace gives one neighbourhood of the tip whose trace in
the subspace is almost contained in every neighbourhood of the tip. -/
theorem stage_neighbourhood (S : Set (Wedge L R)) (cross : ∀ i j, (L i ∩ R j).Finite)
    (i : ι) (hi : left ⁻¹' S ∪ right ⁻¹' S ⊆ L i ∪ R i) :
    ∃ U : Set (Wedge L R), IsOpen U ∧ tip ∈ U ∧
      ∀ V : Set (Wedge L R), IsOpen V → tip ∈ V → ((S ∩ U) \ V).Finite := by
  refine ⟨(left '' L i ∪ right '' R i)ᶜ,
    ((left_closed cross i).union (right_closed cross i)).isOpen_compl, by simp, ?_⟩
  intro V hv ht
  refine ((((hv ht).1 i).image left).union (((hv ht).2 i).image right)).subset ?_
  rintro x ⟨⟨hx, hu⟩, hn⟩
  cases x with
  | tip => exact (hn ht).elim
  | left d =>
    have hr := (hi (Or.inl hx)).resolve_left fun hl ↦ hu (Or.inl (mem_image_of_mem left hl))
    exact Or.inl ⟨d, ⟨hr, hn⟩, rfl⟩
  | right d =>
    have hl := (hi (Or.inr hx)).resolve_right fun hr ↦ hu (Or.inr (mem_image_of_mem right hr))
    exact Or.inr ⟨d, ⟨hl, hn⟩, rfl⟩

/-- The cofinite tests give a countable base on every separable subspace.
Only orthogonality and countable capture are needed. -/
theorem secondCountable_subspace (cross : ∀ i j, (L i ∩ R j).Finite)
    (cover : ∀ C : Set E, C.Countable → ∃ i, C ⊆ L i ∪ R i)
    (S : Set (Wedge L R)) [SeparableSpace S] : SecondCountableTopology S := by
  have hc := countable_subspace S
  have : Countable S := hc
  have hl : Function.Injective (left : E → Wedge L R) := fun _ _ e ↦ left.inj e
  have hr : Function.Injective (right : E → Wedge L R) := fun _ _ e ↦ right.inj e
  obtain ⟨i, hi⟩ := cover _ ((hc.preimage hl).union (hc.preimage hr))
  obtain ⟨U, hu, ht, hU⟩ := stage_neighbourhood S cross i hi
  let W : Set S := Subtype.val ⁻¹' U
  let B := (range (fun x : S ↦ ({x} : Set S)) ∩ {v | IsOpen v}) ∪
    ((fun F : Set S ↦ W \ F) '' {F | F.Finite})
  have hB : B.Countable := ((countable_range _).mono inter_subset_left).union
    (Set.Countable.ofPred_finite.image _)
  refine IsTopologicalBasis.secondCountableTopology ?_ hB
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro V (h | ⟨F, hf, rfl⟩)
    · exact h.2
    · exact (hu.preimage continuous_subtypeVal).sdiff (Set.Finite.isClosed hf)
  intro x V hx hv
  by_cases he : tip = x.val
  · obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hv
    have hfin := (hU O ho (he.symm ▸ (show x.val ∈ O from hx))).preimage
      (Subtype.val_injective (p := fun y ↦ y ∈ S)).injOn
    have hf : (W \ Subtype.val ⁻¹' O).Finite :=
      hfin.subset fun y hy ↦ ⟨⟨y.property, hy.1⟩, hy.2⟩
    exact ⟨_, Or.inr ⟨_, hf, rfl⟩, ⟨show x.val ∈ U from he ▸ ht, fun h ↦ h.2 hx⟩,
      fun y hy ↦ by_contra fun hn ↦ hy.2 ⟨hy.1, hn⟩⟩
  · have ho : IsOpen ({x} : Set S) := by
      have hsingle : ({x} : Set S) = Subtype.val ⁻¹' {x.val} := by
        ext y
        exact Subtype.ext_iff
      rw [hsingle]
      exact (isolated he).preimage continuous_subtypeVal
    exact ⟨_, Or.inl ⟨mem_range_self x, ho⟩, rfl, singleton_subset_iff.mpr hx⟩

/-- Despite the obstruction to group embeddings, every separable subspace is metrizable. -/
theorem IsGap.metrizable_subspace (h : IsGap L R) (S : Set (Wedge L R))
    [SeparableSpace S] : MetrizableSpace S := by
  have := secondCountable_subspace h.cross h.cover S
  exact metrizableSpace_of_t3_secondCountable S

end TopologyByExample.FrechetGap
