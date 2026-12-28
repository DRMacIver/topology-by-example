/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sequence.Subtrees
public import TopologyByExample.Forcing.StemForcing.Laver.Reading
import TopologyByExample.Forcing.Laver.PureFusion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Subtrees which meet a dense set

Let `D` be a dense set of Laver trees. Each Laver tree has a pure extension `S` such that the
subtrees of `S` at its nodes which lie below a member of `D` form a predense set below `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T D s t : ZFSet.{u}}

/-- The part of a tree above a node is the largest subtree with this stem. -/
theorem LaverStem.isCut (h : LaverStem M T s) (ht : t ∈ T) (hst : s ⊆ t) :
    IsCut (laverPoset M) (LaverStem M) T t (subtreeAt T t) := by
  have hT := mem_laverP.mp h.1
  obtain ⟨h1, h2⟩ := isLaverTree_laverSubtree hT h.2 ht hst
  exact ⟨laverPoset_le_iff.mpr ⟨h1, hT, subtreeAt_subset⟩, ⟨mem_laverP.mpr h1, h2⟩,
    fun Z hZ hZT hZt ↦ laverPoset_le_iff.mpr ⟨mem_laverP.mp hZ, h1, fun w hw ↦
      ZFSet.mem_sep.mpr ⟨(laverPoset_le_iff.mp hZT).2.2 hw, hZt.2.2.1 w hw⟩⟩⟩

/-- **Fronts.** -/
theorem LaverStem.exists_fronted (h : LaverStem M T s) (hDM : D ∈ M)
    (hD : (laverPoset M).IsDense D) : ∃ S, (laverPoset M).Le S T ∧ LaverStem M S s ∧
      Fronted (laverPoset M) (LaverStem M) D S := by
  obtain ⟨hT, hs⟩ := h
  have hT := mem_laverP.mp hT
  have hP := laverP_mem (M := M)
  have hTM := hT.1
  have hle := definable_le (laverPoset M)
  have hls := definable2_laver_le_stem hT
  let P (V : ZFSet.{u}) : Prop := ∀ X ∈ laverP M, (laverPoset M).Le X V →
    ∀ t ∈ T, ((laverPoset M).Le V T ∧ IsLaverStem V t) → ((laverPoset M).Le X T ∧ IsLaverStem X t) →
      (∃ d ∈ D, (laverPoset M).Le X d) → ∃ d ∈ D, (laverPoset M).Le V d
  have hPd : Definable1 M P := by unfold P; zfdef [hle, hls]
  obtain ⟨S, hST, hSs, hS⟩ := laver_pure_fusion hT hs P hPd fun U hU t ht ↦ by
    by_cases h : ∃ X, (laverPoset M).Le X U ∧ IsLaverStem X t ∧ ∃ d ∈ D, (laverPoset M).Le X d
    · obtain ⟨X, h1, h2, h3⟩ := h
      exact ⟨X, h1, h2, fun _ _ _ _ _ _ _ _ ↦ h3⟩
    · exact ⟨U, .refl hU.mem_left, ht, fun X _ h1 t' _ h2 h3 h4 ↦
        (h ⟨X, h1, h2.2.unique (laverPoset_le_iff.mp hU).1.2.1 ht ▸ h3.2, h4⟩).elim⟩
  have hSt := (laverPoset_le_iff.mp hST).1
  refine ⟨S, hST, ⟨hST.mem_left, hSs⟩, fun R hR ↦ ?_⟩
  obtain ⟨d, hd, hdR⟩ := hD R hR.mem_left
  obtain ⟨hdt, -, hdS⟩ := laverPoset_le_iff.mp (hdR.trans hR)
  obtain ⟨t, ht⟩ := hdt.2.2.2
  have hst := ht.subset_of_tree_subset hSt.2.1 hdS hSs
  obtain ⟨V, hVT, hVt, hPV, hSV⟩ := hS t (hdS ht.1) hst
  have hVt' := (laverPoset_le_iff.mp hVT).1
  have hcut := LaverStem.isCut ⟨hST.mem_left, hSs⟩ (hdS ht.1) hst
  have hSt' := mem_laverP.mp hcut.2.1.1
  have h1 : (laverPoset M).Le d (subtreeAt S t) := laverPoset_le_iff.mpr ⟨hdt, hSt', fun w hw ↦
    ZFSet.mem_sep.mpr ⟨hdS hw, ht.2.1 w hw⟩⟩
  have h2 : (laverPoset M).Le (subtreeAt S t) V := laverPoset_le_iff.mpr ⟨hSt', hVt', hSV⟩
  obtain ⟨e, he, hVe⟩ := hPV d (mem_laverP.mpr hdt) (h1.trans h2) t
    ((laverPoset_le_iff.mp hVT).2.2 hVt.1) ⟨hVT, hVt⟩ ⟨(h1.trans h2).trans hVT, ht⟩
    ⟨d, hd, .refl (mem_laverP.mpr hdt)⟩
  exact ⟨t, hSt.2.1 (hdS ht.1), _, hcut, e, he, h2.trans hVe, d, hdR, h1⟩

end TopologyByExample.Forcing.RandomKept.Stem
