/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinementBaire
public import TopologyByExample.Theorems.CompletelyBaire
import TopologyByExample.Theorems.NodecCategory

/-!
# Complete Baireness after countable deletions

If a crowded subspace meets an ordinary open set, the intersection
is uncountable. Its closure is therefore unchanged by refinement,
and the Baire argument on a closed crowded subspace applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CocountableRefinement

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Refinement commutes with restricting to a subspace. -/
theorem subtype_embedding (S : Set X) :
    IsEmbedding (fun z : CocountableRefinement S ↦ ofOrig (X := X) z.val.val) := by
  let i (z : CocountableRefinement S) := ofOrig (X := X) z.val.val
  refine ⟨isInducing_iff_nhds.mpr fun z ↦ le_antisymm ?_ ?_,
    fun _ _ h ↦ toOrig_injective (Subtype.ext (congrArg (toOrig (X := X)) h))⟩
  · rw [← map_le_iff_le_comap]
    intro W hw
    obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hw
    obtain ⟨A, ha, C, hc, hm, ht⟩ := isOpen_iff.mp ho (i z) hz
    change i ⁻¹' W ∈ 𝓝 z
    exact mem_of_superset ((isOpen_sdiff_countable (ha.preimage continuous_subtypeVal)
      (hc.preimage Subtype.val_injective)).mem_nhds (show z.val ∈
        Subtype.val ⁻¹' A \ (Subtype.val : S → X) ⁻¹' C from hm)) fun y hy ↦ hu (ht (i y) hy)
  intro W hw
  obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hw
  obtain ⟨A, ha, C, hc, hm, ht⟩ := isOpen_iff.mp ho z hz
  obtain ⟨B, hb, rfl⟩ := isOpen_induced_iff.mp ha
  refine mem_comap.mpr ⟨_, (isOpen_sdiff_countable hb (hc.image Subtype.val)).mem_nhds
    (show (i z).val ∈ B \ Subtype.val '' C from ⟨hm.1, ?_⟩), fun y hy ↦ hu (ht y ?_)⟩
  · rintro ⟨s, hs, he⟩
    exact hm.2 ((show s = z.val from Subtype.ext he) ▸ hs)
  exact ⟨hy.1, fun hc ↦ hy.2 (mem_image_of_mem _ hc)⟩

private theorem meets {f : Y → CocountableRefinement X} (hf : IsEmbedding f)
    (hy : ¬ HasIsolatedPoint Y) {x : X} (hx : x ∈ closure (range (toOrig ∘ f)))
    {A C : Set X} (ha : IsOpen A) (hm : x ∈ A) (hc : C.Countable) :
    ∃ y, toOrig (f y) ∈ A \ C := by
  obtain ⟨_, hz, z, rfl⟩ := mem_closure_iff.mp hx A ha hm
  by_contra hn
  let W := {p : CocountableRefinement X | p.val ∈ A \ (C \ {toOrig (f z)})}
  have ho : IsOpen W := isOpen_sdiff_countable ha (hc.mono sdiff_subset)
  have he : f ⁻¹' W = {z} := by
    ext y
    constructor
    · intro h
      refine hf.injective (toOrig_injective ?_)
      exact by_contra fun hne ↦ h.2 ⟨by_contra fun h' ↦ hn ⟨y, h.1, h'⟩, hne⟩
    rintro rfl
    exact ⟨hz, fun h ↦ h.2 rfl⟩
  exact hy ⟨z, he ▸ ho.preimage hf.continuous⟩

private theorem closure_crowded {f : Y → CocountableRefinement X} (hf : IsEmbedding f)
    (hy : ¬ HasIsolatedPoint Y) :
    ¬ HasIsolatedPoint (closure (range (toOrig ∘ f))) := by
  rintro ⟨x, hx⟩
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hx
  have hm : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V from he.symm ▸ mem_singleton x
  obtain ⟨y, hY, hyx⟩ := meets hf hy x.property hv hm (countable_singleton x.val)
  let z : closure (range (toOrig ∘ f)) := ⟨_, subset_closure (mem_range_self y)⟩
  have hh : z ∈ Subtype.val ⁻¹' V := hY
  rw [he] at hh
  exact hyx (congrArg Subtype.val (mem_singleton_iff.mp hh))

private theorem closure_inside {f : Y → CocountableRefinement X} (hf : IsEmbedding f)
    (hy : ¬ HasIsolatedPoint Y) {x : X} (hx : x ∈ closure (range (toOrig ∘ f))) :
    ofOrig x ∈ closure (range f) := by
  refine mem_closure_iff.mpr fun U hu hu' ↦ ?_
  obtain ⟨A, ha, C, hc, hm, hs⟩ := isOpen_iff.mp hu _ hu'
  obtain ⟨y, h⟩ := meets hf hy hx ha hm.1 hc
  exact ⟨f y, hs _ h, mem_range_self y⟩

/-- Complete Baireness of a T₁ space passes to its cocountable refinement. -/
theorem completelyBaire [T1Space X] (h : CompletelyBaire X) :
    CompletelyBaire (CocountableRefinement X) := by
  intro F hc
  refine baire_of_open_secondCategory fun U hu hn hm ↦ ?_
  let f : U → CocountableRefinement X := (Subtype.val : F → _) ∘ Subtype.val
  have he : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hy := no_isolated_of_meagre hm
  let S := closure (range (toOrig ∘ f))
  have : BaireSpace S := h _ isClosed_closure
  have : BaireSpace (CocountableRefinement S) := baireSpace (closure_crowded he hy)
  have hs : closure (range f) ⊆ F := closure_minimal
    (range_subset_iff.mpr fun x ↦ x.val.property) hc
  let g (z : CocountableRefinement S) : F :=
    ⟨ofOrig z.val.val, hs (closure_inside he hy z.val.property)⟩
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp (subtype_embedding S)
  have := (hu.preimage hg.continuous).baireSpace
  have hq := hg.restrictPreimage U
  have hsur : Surjective (U.restrictPreimage g) := by
    intro y
    let z : S := ⟨_, subset_closure (mem_range_self y)⟩
    exact ⟨⟨ofOrig z, y.property⟩, rfl⟩
  have : BaireSpace U := IsOpenQuotientMap.baireSpace
    ⟨hsur, hq.continuous, (hq.isOpenEmbedding_of_surjective hsur).isOpenMap⟩
  have := hn.to_subtype
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hm

end TopologyByExample.CocountableRefinement
