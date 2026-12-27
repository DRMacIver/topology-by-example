/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarSeparated
public import TopologyByExample.Theorems.SelectionConsequences
public import TopologyByExample.Theorems.NoetherianValues
import Mathlib.Tactic.TypeStar

/-!
# Dense compact subspaces from the specialisation preorder

A maximal antichain for specialisation is a T₁ subspace whose
saturation is dense. Without infinite discrete subspaces this
antichain is Noetherian, and its saturation is compact and
sequentially compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every space contains a T₁ subspace with dense saturation. -/
theorem exists_t1_dense_saturation (X : Type*) [TopologicalSpace X] :
    ∃ A : Set X, T1Space A ∧ Dense (saturation A) := by
  let C := {S : Set X | ∃ x y : X, x ⤳ y ∧ S = {x, y}}
  have hc : ⋃₀ C = univ := eq_univ_of_forall fun x ↦
    mem_sUnion.mpr ⟨{x, x}, ⟨x, x, specializes_refl x, rfl⟩, mem_insert _ _⟩
  obtain ⟨A, ha, he⟩ := StarCover.exists_separated_star hc
  refine ⟨A, t1Space_iff_specializes_imp_eq.mpr ?_, dense_iff_inter_open.mpr ?_⟩
  · intro x y h
    have hs : x.val ⤳ y.val := h.map continuous_subtypeVal
    exact Subtype.ext (ha _ ⟨x.val, y.val, hs, rfl⟩
      ⟨x.property, mem_insert _ _⟩ ⟨y.property, mem_insert_of_mem _ rfl⟩)
  rintro U ho ⟨x, hx⟩
  obtain ⟨S, ⟨p, q, hp, rfl⟩, hm, a, ha, hma⟩ :=
    StarCover.mem_star.mp (show x ∈ StarCover.star A C by rw [he]; trivial)
  rcases hm with rfl | hm <;> rcases hma with rfl | hma
  · exact ⟨_, hx, subset_saturation _ ha⟩
  · exact ⟨_, hx, mem_saturation_iff.mpr ⟨_, ha,
      specLE_iff_specializes.mpr (show x ⤳ a from hma.symm ▸ hp)⟩⟩
  · exact ⟨_, hp.mem_open ho (hm ▸ hx), subset_saturation _ ha⟩
  exact ⟨_, hm ▸ hx, subset_saturation _ (hma ▸ ha)⟩

/-- Saturations of sequentially compact sets are sequentially compact. -/
theorem isSeqCompact_saturation {A : Set X} (h : IsSeqCompact A) :
    IsSeqCompact (saturation A) := by
  intro x hx
  choose a ha hs using fun n ↦ mem_saturation_iff.mp (hx n)
  obtain ⟨z, hz, φ, hm, ht⟩ := h (x := a) ha
  refine ⟨z, subset_saturation _ hz, φ, hm, tendsto_nhds.mpr fun U hu hzu ↦ ?_⟩
  exact mem_of_superset (ht (hu.mem_nhds hzu)) fun n hn ↦
    specLE_iff_forall_isOpen.mp (hs (φ n)) U hu hn

namespace NoInfiniteDiscreteSubspace

/-- There is a dense subspace that is both compact and sequentially compact. -/
theorem dense_compact (X : Type*) [TopologicalSpace X] [NoInfiniteDiscreteSubspace X] :
    ∃ K : Set X, Dense K ∧ IsCompact K ∧ IsSeqCompact K := by
  obtain ⟨A, ht, hd⟩ := exists_t1_dense_saturation X
  have : NoInfiniteDiscreteSubspace A := of_embedding IsEmbedding.subtypeVal
  have : NoetherianSpace A := noetherian
  have hc : IsCompact A := isCompact_iff_compactSpace.mpr inferInstance
  have hs : IsSeqCompact A := isSeqCompact_iff_seqCompactSpace.mpr
    NoetherianValues.sequentiallyCompact
  exact ⟨_, hd, IsCompact.saturation hc, isSeqCompact_saturation hs⟩

/-- The dense compact subspace supplies a common witness for every sequence of open sets. -/
theorem compactBounded [NoInfiniteDiscreteSubspace X] : CompactBoundedSpace X := by
  obtain ⟨_, hd, hc, -⟩ := dense_compact X
  exact .of_compact_dense hc hd

/-- Countable pracompactness follows by using the dense compact subspace. -/
theorem countablyPracompact [NoInfiniteDiscreteSubspace X] : CountablyPracompactSpace X := by
  obtain ⟨_, hd, hc, -⟩ := dense_compact X
  exact .of_compact_dense hc hd

/-- Selections in the dense subspace have a convergent subsequence. -/
theorem selectivelySequentially [NoInfiniteDiscreteSubspace X] :
    SelectivelySequentiallyPseudocompactSpace X := by
  obtain ⟨K, hd, -, hs⟩ := dense_compact X
  intro U ho hn
  choose u hu hm using fun n ↦ hd.inter_open_nonempty _ (ho n) (hn n)
  obtain ⟨x, -, h⟩ := hs (x := u) hm
  exact ⟨u, hu, x, h⟩

end NoInfiniteDiscreteSubspace

end TopologyByExample
