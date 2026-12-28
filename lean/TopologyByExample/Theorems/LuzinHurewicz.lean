/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.GroupableHurewicz
public import TopologyByExample.Theorems.ProjectiveProperties

/-!
# Luzin subsets fail the Hurewicz property

A Luzin subset of a perfect Polish space has dense complement. Bounded selections
would make the subset meagre, contradicting the Luzin property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
namespace TopologyByExample.IsLuzinSet

open SelectionPrinciples

section

variable {X : Type*} [TopologicalSpace X] [PolishSpace X] [PerfectSpace X]
  {L : Set X} (hL : IsLuzinSet L)

include hL

/-- A Luzin subset of a perfect Polish space contains no nonempty open set. -/
theorem dense_compl : Dense Lᶜ := by
  apply interior_eq_empty_iff_dense_compl.mp
  by_contra h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let B := interior L ∩ Dᶜ
  have hu : ¬B.Countable := by
    intro hb
    have hcount : (interior L).Countable := hb.of_sdiff hc
    apply not_isMeagre_of_isOpen isOpen_interior (ne_empty_iff_nonempty.mp h)
    have he : interior L = ⋃ x ∈ interior L, ({x} : Set X) := by simp only [biUnion_of_singleton]
    rw [he]
    refine isMeagre_biUnion hcount fun x _ ↦ IsNowhereDense.isMeagre ?_
    change interior (closure {x}) = ∅
    rw [closure_singleton, interior_singleton]
  let : PolishSpace B := (isOpen_interior.isGδ.inter hc.isGδ_compl).polishSpace
  obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := B) (fun hc ↦ hu (by simpa only [countable_univ_iff, countable_coe_iff] using hc))
  let g : (ℕ → Bool) → X := Subtype.val ∘ f
  have hg : Continuous g := continuous_subtypeVal.comp hf
  have hgL : range g ⊆ L := range_subset_iff.mpr fun t ↦ interior_subset (f t).property.1
  have hdn : Dense (range g)ᶜ := hd.mono fun x hx ⟨t, ht⟩ ↦
    (f t).property.2 (show g t ∈ D from ht.symm ▸ hx)
  have hn := (isCompact_range hg).isClosed.isNowhereDense_iff.mpr
    (interior_eq_empty_iff_dense_compl.mpr hdn)
  have hcount := hL.countable_inter (range g) hn.isMeagre
  rw [inter_eq_right.mpr hgL] at hcount
  exact LuzinRealSubsets.not_countable_cantor (countable_of_injective_of_countable_image
    (Subtype.val_injective.comp hi).injOn (by rwa [image_univ]))

/-- Bounded selections on a Luzin set would make the set meagre. -/
theorem not_hurewicz : ¬Hurewicz L := by
  let := TopologicalSpace.metrizableSpaceMetric X
  intro h
  have hb := (hurewicz_iff_lindelof_boundedCovers.mp h).2
  have := hL.countable_inter L (hb.isMeagre hL.dense_compl)
  exact hL.not_countable (by rwa [inter_self] at this)

end

/-- A continuous surjection onto a Luzin set obstructs projective Hurewicz selection. -/
theorem not_projectivelyHurewicz {X : Type} [TopologicalSpace X] [PolishSpace X]
    [PerfectSpace X] {L : Set X} (hL : IsLuzinSet L)
    {Y : Type*} [TopologicalSpace Y] {f : Y → L}
    (hc : Continuous f) (hs : Function.Surjective f) : ¬ProjectivelyHurewicz Y := fun h ↦
  hL.not_hurewicz (h L f hc hs)

end TopologyByExample.IsLuzinSet
