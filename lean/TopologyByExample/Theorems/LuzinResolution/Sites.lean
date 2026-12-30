/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Density
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.CompactPartitionReal
import Mathlib.Topology.Instances.Irrational
import Mathlib.Order.Interval.Set.IsoIoo

/-!
# A thin uncountable set of sites from a Luzin set

A copy of Baire space in the open interval pulls boundaries
of closed sets back to nowhere dense sets. Its image of any
Luzin set has the category property used by the resolution.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

private theorem preimage_small {D : Type*} [TopologicalSpace D]
    {i : D → ℝ} (hi : IsEmbedding i) (hd : DenseRange i)
    {j : ℝ → ℝ} (hj : Continuous j) (ho : IsOpenMap j)
    {K : Set ℝ} (hc : IsClosed K) :
    IsMeagre ((j ∘ i) ⁻¹' frontier K) := by
  apply IsNowhereDense.isMeagre
  have hk := (isClosed_frontier (s := K)).preimage (hj.comp hi.continuous)
  rw [IsNowhereDense, hk.closure_eq]
  obtain ⟨U, hu, he⟩ := hi.isInducing.isOpen_iff.mp
    (isOpen_interior (s := (j ∘ i) ⁻¹' frontier K))
  have hsub : j '' U ⊆ frontier K := by
    refine image_subset_iff.mpr ((hd.subset_closure_image_preimage_of_isOpen hu).trans
      (closure_minimal ?_ (isClosed_frontier.preimage hj)))
    rw [he]
    exact image_subset_iff.mpr interior_subset
  refine eq_empty_iff_forall_notMem.mpr fun a ha ↦ ?_
  have hh := interior_maximal hsub (ho U hu) (mem_image_of_mem j (show i a ∈ U from
    show a ∈ i ⁻¹' U from he.symm ▸ ha))
  rw [interior_frontier hc] at hh
  exact hh

/-- The category hypothesis can be satisfied inside the open interval. -/
theorem thin_uncountable (h : SetTheory.ExistsLuzinSet) :
    ∃ E : Set ℝ, Thin E ∧ ¬E.Countable ∧ ∀ x ∈ E, |x| ≤ 1 := by
  obtain ⟨L, hl, hsmall⟩ := h
  obtain ⟨e⟩ := CompactPartitions.irrational_homeomorph
  let i : (ℕ → ℕ) → ℝ := Subtype.val ∘ e.symm
  have hi : IsEmbedding i := IsEmbedding.subtypeVal.comp e.symm.isEmbedding
  have hd : DenseRange i := (denseRange_subtypeVal.mpr dense_irrational).comp
    e.symm.surjective.denseRange continuous_subtypeVal
  let g := (orderIsoIooNegOneOne ℝ).toHomeomorph
  let j : ℝ → ℝ := Subtype.val ∘ g
  have hj : Continuous j := continuous_subtypeVal.comp g.continuous
  have ho : IsOpenMap j := isOpen_Ioo.isOpenMap_subtypeVal.comp g.isOpenMap
  have hn : Injective j := Subtype.val_injective.comp g.injective
  let f := j ∘ i
  refine ⟨f '' L, ?_, fun h' ↦ hl (countable_of_injective_of_countable_image
    (hn.comp hi.injective).injOn h'), ?_⟩
  · intro S
    let K := closure (Subtype.val '' S)
    have hm : IsMeagre (f ⁻¹' frontier K) :=
      preimage_small hi hd hj ho isClosed_closure
    apply countable_of_injective_of_countable_image Subtype.val_injective.injOn
    refine ((hsmall _ hm).image f).mono ?_
    rintro _ ⟨x, ⟨hx, hn'⟩, rfl⟩
    obtain ⟨a, ha, he⟩ := x.property
    refine ⟨a, ⟨ha, ?_⟩, he⟩
    rw [mem_preimage, he]
    exact ⟨subset_closure (subset_closure (mem_image_of_mem _ hx)), hn'⟩
  · rintro _ ⟨a, -, rfl⟩
    exact abs_le.mpr ⟨(g (i a)).property.1.le, (g (i a)).property.2.le⟩

end TopologyByExample.LuzinResolution
