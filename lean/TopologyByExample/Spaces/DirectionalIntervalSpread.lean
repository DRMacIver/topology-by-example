/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalDoubleArrow
public import TopologyByExample.Spaces.DirectionalIntervalCenter
public import TopologyByExample.Spaces.DoubleArrowSpread

/-!
# Spread and the double arrow

The factor is a union of two hereditarily Lindelöf spaces. The square
already contains the double arrow square, which has uncountable spread.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

/-- Together the central interval and the split interval cover the factor. -/
theorem cover : range center ∪ range arrow = univ := by
  rw [range_arrow]
  refine eq_univ_of_forall fun p ↦ ?_
  by_cases h : p.val = ordinary (coord p.val)
  · left
    refine ⟨level p, Subtype.ext ?_⟩
    rcases p.property with h' | h' | h'
    · exact (center_inner (x := level p) h').trans h.symm
    · cases h'.symm.trans h
    cases h'.symm.trans h
  exact Or.inr h

instance : HereditarilyLindelofSpace Space := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro A _
  have hc := (HereditarilyLindelofSpace.isLindelof (center ⁻¹' A)).image
    embedding_center.continuous
  have ha := (HereditarilyLindelofSpace.isLindelof (arrow ⁻¹' A)).image embedding_arrow.continuous
  have hu := hc.union ha
  rwa [image_preimage_eq_inter_range, image_preimage_eq_inter_range, ← inter_union_distrib_left,
    cover, inter_univ] at hu

/-- Hereditary Lindelöfness of a one-coordinate power. -/
theorem hereditarilyLindelof (ι : Type*) [Unique ι] : HereditarilyLindelofSpace (ι → Space) := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro A _
  let e := (Homeomorph.funUnique ι Space).symm
  have h := (HereditarilyLindelofSpace.isLindelof (e ⁻¹' A)).image e.continuous
  rwa [image_preimage_eq _ e.surjective] at h

/-- The double arrow embeds in every nonempty power. -/
theorem embedding_diagonal (ι : Type*) [Nonempty ι] :
    IsEmbedding (fun p : DoubleArrow ↦ fun _ : ι ↦ arrow p) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact IsEmbedding.of_comp (continuous_pi fun _ ↦ embedding_arrow.continuous)
    (continuous_apply i) embedding_arrow

/-- Nonempty powers cannot be second countable. -/
theorem not_secondCountable (ι : Type*) [Nonempty ι] : ¬SecondCountableTopology (ι → Space) :=
  fun _ ↦ DoubleArrow.not_secondCountableTopology (embedding_diagonal ι).secondCountableTopology

/-- The double arrow square embeds once two coordinates are available. -/
theorem exists_embedding_square (ι : Type*) [Nontrivial ι] :
    ∃ f : DoubleArrow × DoubleArrow → ι → Space, IsEmbedding f := by
  classical
  obtain ⟨i, j, h⟩ := exists_pair_ne ι
  let f : DoubleArrow × DoubleArrow → ι → Space :=
    fun p k ↦ if k = i then arrow p.1 else arrow p.2
  have hf : Continuous f := by
    apply continuous_pi
    intro k
    by_cases e : k = i
    · simpa [f, e, Function.comp_def] using embedding_arrow.continuous.comp
        (continuous_fst (X := DoubleArrow) (Y := DoubleArrow))
    simpa [f, e, Function.comp_def] using embedding_arrow.continuous.comp
      (continuous_snd (X := DoubleArrow) (Y := DoubleArrow))
  let g : (ι → Space) → Space × Space := fun x ↦ (x i, x j)
  have hg : Continuous g := (continuous_apply i).prodMk (continuous_apply j)
  refine ⟨f, IsEmbedding.of_comp hf hg ?_⟩
  have he : g ∘ f = Prod.map arrow arrow := by
    funext p
    simp [f, g, Ne.symm h, Prod.map]
  rw [he]
  exact embedding_arrow.prodMap embedding_arrow

/-- Two or more coordinates force uncountable spread. -/
theorem not_countableSpread (ι : Type*) [Nontrivial ι] : ¬CountableSpread (ι → Space) := by
  intro _
  obtain ⟨f, hf⟩ := exists_embedding_square ι
  exact DoubleArrow.not_countableSpread_square (countableSpread_of_embedding hf)

end TopologyByExample.DirectionalInterval
