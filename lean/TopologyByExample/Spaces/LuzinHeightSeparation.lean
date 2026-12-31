/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinRecursion
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.TypeStar

/-!
# Pseudonormality along a compact exhaustion

In the Ψ-space of the Luzin family, each countable closed set lies in
a countable clopen set. This allows a countable closed set in a product
to be separated in bounded pieces, each inside a clopen normal subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinHeights

/-- A countable closed set lies in a countable clopen set. -/
theorem countable_clopen {F : Set LuzinTraces.Space} (hf : IsClosed F) (hc : F.Countable) :
    ∃ C : Set LuzinTraces.Space, IsClopen C ∧ C.Countable ∧ F ⊆ C := by
  let A := LuzinTraces.exampleFamily.data
  obtain ⟨Z, hz⟩ := LuzinTraces.exampleFamily.countablySeparated _ (hc.preimage A.injective_tip)
  obtain ⟨C, hC, hs, -, he⟩ := A.exists_clopen hf isClosed_empty (by simp) hz
  refine ⟨C, hC, ((countable_range A.pt).union hc).mono ?_, hs⟩
  intro x hx
  rcases A.cases_space x with ⟨n, rfl⟩ | ⟨i, rfl⟩
  · exact Or.inl (mem_range_self n)
  right
  change i ∈ A.tip ⁻¹' F
  rw [← he]
  exact hx

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem projection {F : Set (X × Y)} (hf : IsClosed F) {K : Set Y}
    (hk : IsCompact K) : IsClosed (Prod.fst '' (F ∩ Prod.snd ⁻¹' K)) := by
  let e : X × K → X × Y := fun z ↦ (z.1, z.2.val)
  have he : Continuous e := continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have h : Prod.fst '' (F ∩ Prod.snd ⁻¹' K) = Prod.fst '' (e ⁻¹' F) := by
    ext x
    constructor
    · rintro ⟨⟨y, z⟩, ⟨hz, hkz⟩, rfl⟩
      exact ⟨(y, ⟨z, hkz⟩), hz, rfl⟩
    rintro ⟨⟨y, z⟩, hz, rfl⟩
    exact ⟨(y, z.val), ⟨hz, z.property⟩, rfl⟩
  rw [h]
  exact isClosedMap_fst_of_compactSpace _ (hf.preimage he)

private theorem shrink [RegularSpace X] [RegularSpace Y] [LindelofSpace Y]
    {F G : Set (X × Y)} (hf : IsClosed F) (hg : IsClosed G) (hd : Disjoint F G)
    {C : Set X} (ho : IsClopen C) (hc : C.Countable) (hs : Prod.fst '' F ⊆ C) :
    ∃ V, IsOpen V ∧ F ⊆ V ∧ closure V ⊆ Gᶜ := by
  let W : Set (X × Y) := Prod.fst ⁻¹' C
  have hw : IsClopen W := ho.preimage continuous_fst
  have hl : IsLindelof W := by
    have h : W = ⋃ x ∈ C, (Prod.mk x '' (univ : Set Y)) := by
      ext ⟨x, y⟩
      simp [W]
    rw [h]
    exact hc.isLindelof_biUnion fun x _ ↦ isLindelof_univ.image (continuous_const.prodMk
      continuous_id)
  have : LindelofSpace W := isLindelof_iff_lindelofSpace.mp hl
  let e : W → X × Y := Subtype.val
  obtain ⟨U, hu, hfu, hug⟩ := normal_exists_closure_subset
    (hf.preimage (show Continuous e from continuous_subtypeVal))
    (hg.isOpen_compl.preimage continuous_subtypeVal) (preimage_mono (disjoint_left.mp hd))
  refine ⟨e '' U, hw.isOpen.isOpenMap_subtypeVal _ hu, fun z hz ↦ ?_, ?_⟩
  · let w : W := ⟨z, hs (mem_image_of_mem _ hz)⟩
    exact ⟨w, hfu hz, rfl⟩
  exact (hw.isClosed.isClosedMap_subtypeVal.closure_image_subset U).trans
    (image_subset_iff.mpr hug)

/-- Use the first compact level containing each second coordinate to keep
the expanded pieces locally finite. -/
theorem pseudonormal_prod [RegularSpace X] [T2Space Y] [LocallyCompactSpace Y]
    [SigmaCompactSpace Y] (h : ∀ {F : Set X}, IsClosed F → F.Countable →
      ∃ C : Set X, IsClopen C ∧ C.Countable ∧ F ⊆ C) : PseudonormalSpace (X × Y) where
  out := by
    intro F G hc hf hg hd
    let K := CompactExhaustion.choice Y
    let H (n : ℕ) := F ∩ Prod.snd ⁻¹' K.shiftr (n + 1)
    have piece (n : ℕ) : ∃ V, IsOpen V ∧ H n ⊆ V ∧ closure V ⊆ Gᶜ := by
      have hk := K.shiftr.isCompact (n + 1)
      obtain ⟨C, ho, hC, hs⟩ := h (projection hf hk) ((hc.mono inter_subset_left).image _)
      exact shrink (hf.inter (hk.isClosed.preimage continuous_snd)) hg
        (hd.mono_left inter_subset_left) ho hC hs
    choose U ho hs hu using piece
    let V (n : ℕ) := U n \ Prod.snd ⁻¹' K.shiftr n
    have hv (n : ℕ) : IsOpen (V n) :=
      (ho n).sdiff ((K.shiftr.isCompact n).isClosed.preimage continuous_snd)
    have hl : LocallyFinite V := by
      intro z
      obtain ⟨m, hm⟩ := K.shiftr.exists_mem_nhds z.2
      refine ⟨_, continuous_snd.continuousAt.preimage_mem_nhds hm, (finite_Iio m).subset ?_⟩
      rintro n ⟨w, hw, hm'⟩
      exact lt_of_not_ge fun hle ↦ hw.2 (K.shiftr.subset hle hm')
    refine ⟨_, (closure (⋃ n, V n))ᶜ, isOpen_iUnion hv, isClosed_closure.isOpen_compl, ?_, ?_, ?_⟩
    · intro z hz
      obtain ⟨ha, hb⟩ := K.mem_sdiff_shiftr_find z.2
      exact mem_iUnion.mpr ⟨K.find z.2, hs _ ⟨hz, ha⟩, hb⟩
    · rw [hl.closure_iUnion]
      intro z hz hm
      obtain ⟨n, hn⟩ := mem_iUnion.mp hm
      exact hu n (closure_mono sdiff_subset hn) hz
    exact disjoint_left.mpr fun _ hz hn ↦ hn (subset_closure hz)

end TopologyByExample.LuzinHeights
