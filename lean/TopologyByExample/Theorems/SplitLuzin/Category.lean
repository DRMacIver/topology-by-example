/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Separation
public import TopologyByExample.Theorems.SplitLuzin.Shadows
public import TopologyByExample.Theorems.LuzinSets
public import TopologyByExample.Theorems.DenseSets

/-!
# Meagre sets and the Luzin labels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {S : Set ℝ} (h : IsLuzinSet S)

include h

theorem preimage_meagre {M : Set ℝ} (hm : IsMeagre M) :
    ((real (S := S)) ⁻¹' M).Countable := by
  have hc := (h.countable_inter M hm).preimage (Subtype.val_injective (p := (· ∈ S)))
  apply (fibres _ hc).mono
  exact fun x hx ↦ ⟨x.label.property, hx⟩

/-- A split open set omits only countably many points over the real
closure of its projection. -/
theorem closure_gap {U : Set (Twin S)} (hu : IsOpen U) :
    (real ⁻¹' closure (real '' U) \ U).Countable := by
  obtain ⟨W, hw, hs, hc⟩ := shadows hu
  have hb : IsNowhereDense (frontier W) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hw.isClosed_compl)
  have ht := closure_minimal (image_subset_iff.mpr hs) isClosed_closure
  refine (hc.union (preimage_meagre h hb.isMeagre)).mono fun x hx ↦ ?_
  by_cases hm : real x ∈ W
  · exact .inl ⟨hm, hx.2⟩
  exact .inr ⟨ht hx.1, fun hi ↦ hm (interior_subset hi)⟩

theorem nowhere_dense {D : Set (Twin S)} (hd : IsNowhereDense D) : D.Countable := by
  let U := (closure D)ᶜ
  have hu : IsOpen U := isClosed_closure.isOpen_compl
  have he : Dense U := interior_eq_empty_iff_dense_compl.mp hd
  apply (closure_gap h hu).mono
  refine fun x hx ↦ ⟨?_, fun hn ↦ hn (subset_closure hx)⟩
  exact continuous_real.closure_preimage_subset _ (closure_mono
    (subset_preimage_image real U) (he x))

theorem meagre {D : Set (Twin S)} (hd : IsMeagre D) : D.Countable := by
  obtain ⟨A, ha, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hd
  exact (hc.sUnion fun a hm ↦ nowhere_dense h (ha a hm)).mono hs

/-- In particular every nowhere dense set is closed. -/
theorem nodec : NodecSpace (Twin S) :=
  fun _ hd ↦ countable_closed.out _ (nowhere_dense h hd)

theorem baire (hs : Thick S) : BaireSpace (Twin S) := by
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  have hc : (⋃ n, (f n)ᶜ).Countable := countable_iUnion fun n ↦
    nowhere_dense h ((isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho n, hd n⟩).2)
  by_contra he
  refine large_open hs hu hn (hc.mono fun x hx ↦ ?_)
  by_contra h'
  exact he ⟨x, hx, mem_iInter.mpr fun n ↦ by_contra fun hh ↦ h' (mem_iUnion.mpr ⟨n, hh⟩)⟩

end TopologyByExample.SplitLuzin
