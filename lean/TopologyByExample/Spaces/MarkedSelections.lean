/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedInterval
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CompletelyBaire
import all TopologyByExample.Spaces.MarkedInterval
import all TopologyByExample.Theorems.CoverGames

/-!
# Relatively compact pieces of the marked interval

The common core is relatively compact for ambient open covers. Each
of the remaining countable parts is a closed crowded subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.MarkedInterval

theorem sigmaRelative : CoverGames.SigmaRelative Space := by
  classical
  have he : (⋃ n, Q n).Nonempty := (dense_Q 0).nonempty.mono (subset_iUnion Q 0)
  obtain ⟨f, hf⟩ := countable_exception.exists_eq_range he
  let A n := insert (⟨f n⟩ : Space) (Space.val ⁻¹' core)
  constructor
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, fun n U h ↦ ?_⟩
  · by_cases hm : x.val ∈ core
    · exact mem_iUnion.mpr ⟨0, .inr hm⟩
    have hmem : x.val ∈ ⋃ n, Q n := not_not.mp hm
    rw [hf] at hmem
    obtain ⟨n, hn⟩ := hmem
    exact mem_iUnion.mpr ⟨n, .inl (Space.ext hn.symm)⟩
  choose W hw hm using fun t : I ↦ CoverGames.pick (⟨t⟩ : Space) U h
  choose V hv hx hs using fun t ↦ h.2.1 _ (hw t) (⟨t⟩ : Space) (hm t)
  obtain ⟨T, ht⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun t _ ↦ mem_iUnion.mpr ⟨t, hx t⟩)
  refine ⟨insert (W (f n)) (W '' (T : Set I)), insert_subset (hw _)
    (image_subset_iff.mpr fun t _ ↦ hw t), (T.finite_toSet.image W).insert _, ?_⟩
  rintro x (rfl | hx)
  · exact mem_sUnion.mpr ⟨_, mem_insert _ _, hm (f n)⟩
  obtain ⟨t, htt, hxv⟩ := mem_iUnion₂.mp (ht (mem_univ x.val))
  exact mem_sUnion.mpr ⟨W t, .inr (mem_image_of_mem _ htt), hs t ⟨hxv, core_subset _ hx⟩⟩

theorem not_completelyBaire : ¬ CompletelyBaire Space := by
  intro h
  let F := Space.val ⁻¹' Q 0
  have hf : IsClosed F := isOpen_compl_iff.mp
    (fun _ hx ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ hy hm ↦ hx (hy.2 0 hm)⟩)
  have : BaireSpace F := h F hf
  have hq : (Q 0).Countable := countable_exception.mono (subset_iUnion Q 0)
  have : Countable F := hq.preimage (show Function.Injective Space.val from fun _ _ ↦ Space.ext)
  obtain ⟨y, hy⟩ := (dense_Q 0).nonempty
  have : Nonempty F := ⟨⟨⟨y⟩, hy⟩⟩
  obtain ⟨x, hx⟩ := hasIsolatedPoint_of_countable_of_not_isMeagre_univ
    (not_isMeagre_of_isOpen (X := F) isOpen_univ univ_nonempty)
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hx
  have hxu : x ∈ Subtype.val ⁻¹' U := he.symm ▸ mem_singleton x
  obtain ⟨V, hv, hxv, hs⟩ := hu x.val hxu
  obtain ⟨z, hz, hne⟩ := (dense_compl_singleton x.val.val).inter_open_nonempty V hv ⟨_, hxv⟩
  obtain ⟨w, ⟨hw, hn⟩, hq⟩ := (dense_Q 0).inter_open_nonempty _
    (hv.inter isClosed_singleton.isOpen_compl) ⟨z, hz, hne⟩
  let t : F := ⟨⟨w⟩, hq⟩
  have hl : w ∈ leaf x.val.val := by
    rw [leaf_eq (show x.val.val ∈ Q 0 from x.property)]
    exact .inr hq
  have ht : t ∈ Subtype.val ⁻¹' U := hs
    (show (⟨w⟩ : Space) ∈ Space.val ⁻¹' (V ∩ leaf x.val.val) from ⟨hw, hl⟩)
  rw [he] at ht
  exact hn (congrArg (fun a : F ↦ a.val.val) (mem_singleton_iff.mp ht))

end TopologyByExample.MarkedInterval
