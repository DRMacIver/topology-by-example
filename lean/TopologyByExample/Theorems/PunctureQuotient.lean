/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Collapsing the complement of an open chart

A homeomorphism onto the complement of one point in a compact space
extends by that point across a closed remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CWComplexes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [T2Space Y] [CompactSpace X] [CompactSpace Y]

/-- Present a compact space as a quotient with a single prescribed exceptional fibre. -/
theorem puncture_quotient {A : Set X} (ha : IsClosed A) (hn : A.Nonempty)
    {p : Y} (e : (Aᶜ : Set X) ≃ₜ ({p}ᶜ : Set Y)) :
    ∃ f : C(X, Y), IsQuotientMap f ∧ ∀ x y, f x = f y → x = y ∨ x ∈ A ∧ y ∈ A := by
  classical
  let f (x : X) := if h : x ∈ Aᶜ then (e ⟨x,h⟩).val else p
  let g : (Aᶜ : Set X) → Y := fun x ↦ (e x).val
  have hg : IsOpenEmbedding g :=
    isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.comp e.isOpenEmbedding
  have hr : range g = {p}ᶜ := by
    change range (Subtype.val ∘ e) = _
    rw [range_comp, e.surjective.range_eq, image_univ, Subtype.range_val]
  have hv (x : (Aᶜ : Set X)) : f x = g x := dite_eq_left x.property
  have hf (x : X) (hx : x ∈ A) : f x = p := dite_eq_right (show x ∉ Aᶜ from fun hh ↦ hh hx)
  have pre (S : Set Y) (hs : p ∉ S) : f ⁻¹' S = Subtype.val '' (g ⁻¹' S) := by
    ext x
    refine ⟨fun hx ↦ ?_, ?_⟩
    · by_cases h : x ∈ A
      · exact (hs (hf x h ▸ (show f x ∈ S from hx))).elim
      · exact ⟨⟨x, h⟩, by rw [mem_preimage, ← hv]; exact hx, rfl⟩
    · rintro ⟨z, hz, rfl⟩
      rwa [mem_preimage, hv]
  have hc : Continuous f := by
    rw [continuous_iff_isClosed]
    intro S hs
    by_cases h : p ∈ S
    · rw [← isOpen_compl_iff, ← preimage_compl, pre _ (show p ∉ Sᶜ from fun hh ↦ hh h)]
      exact ha.isOpen_compl.isOpenMap_subtypeVal _ (hs.isOpen_compl.preimage hg.continuous)
    · rw [pre S h]
      have hk : IsCompact (g ⁻¹' S) := by
        rw [hg.isEmbedding.isCompact_iff, image_preimage_eq_of_subset]
        · exact hs.isCompact
        · rw [hr]
          exact fun x hx he ↦ h ((show x = p from he) ▸ hx)
      exact (hk.image continuous_subtypeVal).isClosed
  have hs : Surjective f := by
    intro y
    by_cases hy : y = p
    · obtain ⟨x, hx⟩ := hn
      exact ⟨x, (hf x hx).trans hy.symm⟩
    · obtain ⟨x, hx⟩ := hr.symm.subset (show y ∈ {p}ᶜ from hy)
      exact ⟨x, (hv x).trans hx⟩
  have hp (x : X) : f x = p → x ∈ A := by
    intro hx
    by_contra h
    exact (e ⟨x,h⟩).property ((hv ⟨x,h⟩).symm.trans hx)
  refine ⟨⟨f, hc⟩, hc.isClosedMap.isQuotientMap hc hs, fun x y he ↦ ?_⟩
  change f x = f y at he
  by_cases h : f x = p
  · exact Or.inr ⟨hp x h, hp y (he.symm.trans h)⟩
  have hx : x ∈ Aᶜ := fun hn ↦ h (hf x hn)
  have hy : y ∈ Aᶜ := fun hn ↦ h (he.trans (hf y hn))
  exact Or.inl (congrArg Subtype.val
    (hg.injective ((hv ⟨x,hx⟩).symm.trans (he.trans (hv ⟨y,hy⟩)))))

assert_standard_axioms puncture_quotient

end TopologyByExample.CWComplexes
