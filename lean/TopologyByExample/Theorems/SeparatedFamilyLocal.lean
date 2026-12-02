/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparatedFamilyRemainder
public import TopologyByExample.Theorems.LocalParovicenko

/-!
# Local remainder models from countable subfamilies

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

universe u v

variable {X : Type u} {ι : Type v} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Away from a closed tail, a separated family's remainder has an open model
in a countable subfamily's remainder. -/
theorem exists_local_remainder_model (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X))
    {J : Set ι} (hJ : J.Countable) (C : Clopens X) (htail : ∀ i ∉ J, f i ∈ C)
    (x : ↥(closure (range f) \ range f)) (hxC : x.val ∉ C) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (g : Y → ↥(closure (range f) \ range f)),
      IsOpenEmbedding g ∧ InfiniteGdeltaInterior Y ∧ x ∈ range g := by
  let R := closure (range f) \ range f
  let Q := closure (f '' J) \ f '' J
  have hlocal : R ∩ (C : Set X)ᶜ = Q ∩ (C : Set X)ᶜ :=
    local_remainder_eq f U hf hU C.isClosed htail
  have hxQ : x.val ∈ Q := by
    have hx : x.val ∈ R ∩ (C : Set X)ᶜ := ⟨x.property, hxC⟩
    exact (hlocal ▸ hx).1
  let : Countable J := hJ.to_subtype
  have hJinf : Infinite J := by
    rcases finite_or_infinite J with h | h
    · let : Finite J := h
      have hfin : (f '' J).Finite := by
        rw [← range_subfamily f J]
        exact finite_range _
      exact (hxQ.2 (hfin.isClosed.closure_eq ▸ hxQ.1)).elim
    · exact h
  let : Infinite J := hJinf
  have hpair : Pairwise fun i j : J ↦ Disjoint (U i.val : Set X) (U j.val : Set X) :=
    fun _ _ h ↦ hU (Subtype.val_injective.ne h)
  obtain ⟨e⟩ := exists_homeomorph_countable_remainder hS (fun j : J ↦ f j.val)
    (fun j : J ↦ U j.val) (fun j ↦ hf j.val) hpair
  have he : closure (range (fun j : J ↦ f j.val)) \ range (fun j : J ↦ f j.val) = Q := by
    rw [range_subfamily]
  let eQ : StoneCechRemainder ≃ₜ Q := e.trans (Homeomorph.setCongr he)
  have hGQ : InfiniteGdeltaInterior Q :=
    StoneCechRemainder.infiniteGdeltaInterior.of_isOpenEmbedding eQ.symm.isOpenEmbedding
  let O := Q ∩ (C : Set X)ᶜ
  have hOQ : O ⊆ Q := inter_subset_left
  have hOR : O ⊆ R := fun y hy ↦ subfamily_remainder_subset f U hf hU J hy.1
  have hopenQ : IsOpen ((Subtype.val : Q → X) ⁻¹' O) := by
    have heq : (Subtype.val : Q → X) ⁻¹' O = Subtype.val ⁻¹' (C : Set X)ᶜ := by
      ext y
      exact and_iff_right y.property
    rw [heq]
    exact C.isClopen.compl.isOpen.preimage continuous_subtypeVal
  have hopenR : IsOpen ((Subtype.val : R → X) ⁻¹' O) := by
    have heq : (Subtype.val : R → X) ⁻¹' O = Subtype.val ⁻¹' (C : Set X)ᶜ := by
      ext y
      constructor
      · exact fun h ↦ h.2
      · intro hy
        change y.val ∈ Q ∩ (C : Set X)ᶜ
        rw [← hlocal]
        exact ⟨y.property, hy⟩
    rw [heq]
    exact C.isClopen.compl.isOpen.preimage continuous_subtypeVal
  have hiQ : IsOpenEmbedding (inclusion hOQ) := IsOpenEmbedding.inclusion hOQ hopenQ
  have hiR : IsOpenEmbedding (inclusion hOR) := IsOpenEmbedding.inclusion hOR hopenR
  refine ⟨↥O, inferInstance, inclusion hOR, hiR, hGQ.of_isOpenEmbedding hiQ, ?_⟩
  exact ⟨⟨x.val, hxQ, hxC⟩, Subtype.ext rfl⟩

end TopologyByExample.ClopenPatterns
