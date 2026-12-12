/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakCompactSets
public import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.SmallClasses

/-!
# Uncountable tightness of Novák's space

Every subspace of `βℕ` meeting every infinite closed set has uncountable tightness.
A continuous surjection of `βℕ` onto its cube gives two spare coordinates. One makes
the fibres of the projection onto the first two coordinates infinite, so they meet the
subspace. The other ensures that a closure point in the first coordinate can be lifted
to a closure point in the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

private abbrev U := Ultrafilter ℕ

private theorem exists_cube_surjection : ∃ f : U → (U × U) × U, Continuous f ∧
    Function.Surjective f := by
  have : SeparableSpace U := StoneCechNaturals.separableSpace
  obtain ⟨f, ⟨hf, he⟩, -⟩ := StoneCechNaturals.existsUnique_continuous_comp_pure_eq
    (denseSeq ((U × U) × U))
  refine ⟨f, hf, fun x ↦ ?_⟩
  have hx := denseRange_denseSeq ((U × U) × U) x
  rw [← he] at hx
  exact closure_minimal (range_comp_subset_range _ _) (isCompact_range hf).isClosed hx

private theorem infinite_of_image_univ {K : Set U} {g : U → U}
    (hg : ∀ y, ∃ x ∈ K, g x = y) : K.Infinite := by
  intro h
  have hsub : NovakAccumulation.principals ⊆ g '' K := fun y _ ↦ hg y
  exact NovakAccumulation.principals_infinite ((h.image g).subset hsub)

/-- A subspace of the ultrafilter space meeting every infinite closed set cannot have
countable tightness. -/
theorem not_countablyTightSpace_of_meets_infinite_closed {S : Set (Ultrafilter ℕ)}
    (hS : ∀ K : Set (Ultrafilter ℕ), IsClosed K → K.Infinite → ∃ x ∈ S, x ∈ K) :
    ¬CountablyTightSpace S := by
  intro h
  obtain ⟨f, hf, hsur⟩ := exists_cube_surjection
  let g : U → U × U := fun x ↦ (f x).1
  have hg : Continuous g := hf.fst
  have hp : ∀ y, ∃ x ∈ S, g x = y := by
    intro y
    apply hS (g ⁻¹' {y}) (isClosed_singleton.preimage hg)
    apply infinite_of_image_univ (g := fun x ↦ (f x).2)
    intro z
    obtain ⟨x, hx⟩ := hsur (y, z)
    exact ⟨x, congrArg Prod.fst hx, congrArg Prod.snd hx⟩
  apply CompactHausdorff.not_countablyTight_ultrafilter_nat
  refine ⟨fun A p hA ↦ ?_⟩
  let B : Set S := {x | (g x.val).1 ∈ A}
  let L := closure (Subtype.val '' B)
  have hL : IsClosed L := isClosed_closure
  have hcov : A ×ˢ (univ : Set U) ⊆ g '' L := by
    rintro ⟨a, z⟩ ⟨ha, -⟩
    obtain ⟨x, hx, hxg⟩ := hp (a, z)
    refine ⟨x, subset_closure ⟨⟨x, hx⟩, ?_, rfl⟩, hxg⟩
    change (g x).1 ∈ A
    rwa [hxg]
  let K := L ∩ (fun x ↦ (g x).1) ⁻¹' {p}
  have hK : K.Infinite := by
    apply infinite_of_image_univ (g := fun x ↦ (g x).2)
    intro z
    have hz : (p, z) ∈ closure (A ×ˢ (univ : Set U)) := by
      rw [closure_prod_eq, closure_univ]
      exact ⟨hA, trivial⟩
    obtain ⟨x, hx, hxg⟩ := closure_minimal hcov (hL.isCompact.image hg).isClosed hz
    exact ⟨x, ⟨hx, congrArg Prod.fst hxg⟩, congrArg Prod.snd hxg⟩
  obtain ⟨x, hx, hxL, hxp⟩ := hS K (hL.inter (isClosed_singleton.preimage hg.fst)) hK
  have hcl : (⟨x, hx⟩ : S) ∈ closure B := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    exact hxL
  obtain ⟨C, hc, hcnt, hmem⟩ := h.out _ _ hcl
  let k : S → U := fun y ↦ (g y.val).1
  refine ⟨k '' C, image_subset_iff.mpr hc, hcnt.image _, ?_⟩
  have he : k ⟨x, hx⟩ = p := hxp
  rw [← he]
  exact image_closure_subset_closure_image (hg.fst.comp continuous_subtypeVal)
    (mem_image_of_mem k hmem)

namespace NovakSpace

/-- Every compact subset of Novák's space is finite. -/
theorem anticompactSpace : AnticompactSpace Carrier :=
  ⟨fun _ ↦ finite_of_isCompact⟩

/-- Novák's space fails countable tightness because it meets every infinite closed subset
of the ambient ultrafilter space. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Carrier := by
  apply not_countablyTightSpace_of_meets_infinite_closed
  intro K hK hi
  obtain ⟨B, hB, hc, hb⟩ := hi.exists_subset_countable_infinite
  obtain ⟨p, hp, hpc, -⟩ := meets_accumulation ⟨B, hc, hb⟩
  exact ⟨p, Or.inr hp, closure_minimal hB hK hpc⟩

end NovakSpace

end TopologyByExample
