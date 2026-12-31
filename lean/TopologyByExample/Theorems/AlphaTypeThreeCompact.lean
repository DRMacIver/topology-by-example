/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PointwiseTypeCriteria
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Compact tests for the α-properties at points of countable type

Truncate the rows along a decreasing neighbourhood base of a compact
set through their limit. Adjoining the truncated rows to the compact
set preserves compactness. The finite remainders of the rows do not
affect any of the five α-properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- A compact set through the limit can absorb tails of the rows
simultaneously if the point has countable type. -/
theorem compact_tails {x : X} (h : HasCountableTypeAt x) {s : ℕ → Set X}
    (hs : ∀ n, Converges x (s n)) :
    ∃ L : Set X, IsCompact L ∧ x ∈ L ∧ ∀ n, (s n \ L).Finite := by
  classical
  obtain ⟨K, hx, hk, hb⟩ := h
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  let L := K ∪ ⋃ n, s n ∩ B n
  refine ⟨L, ?_, .inl hx, fun n ↦ (hs n (B n) ((ho n).1.mem_nhds ((ho n).2 hx))).subset
    fun y hy ↦ ⟨hy.1, fun hyb ↦ hy.2 (.inr (mem_iUnion.mpr ⟨n, hy.1, hyb⟩))⟩⟩
  refine isCompact_of_finite_subcover fun U hu hc ↦ ?_
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover U hu (subset_union_left.trans hc)
  let W := ⋃ i ∈ F, U i
  have hw : IsOpen W := isOpen_biUnion fun i _ ↦ hu i
  obtain ⟨N, hn⟩ := hh.mem_iff.mp (hw.mem_nhdsSet.mpr hf)
  have hfin : (L \ W).Finite := by
    refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ W) fun n _ ↦
      hs n _ (hw.mem_nhds (hf hx))).subset ?_
    intro y hy
    obtain ⟨n, hys, hyb⟩ := mem_iUnion.mp (hy.1.resolve_left fun e ↦ hy.2 (hf e))
    have hlt : n < N := lt_of_not_ge fun hle ↦ hy.2 (hn (hh.antitone hle hyb))
    exact mem_iUnion₂.mpr ⟨n, hlt, hys, hy.2⟩
  obtain ⟨G, hg⟩ := hfin.isCompact.elim_finite_subcover U hu (sdiff_subset.trans hc)
  refine ⟨F ∪ G, fun y hy ↦ ?_⟩
  by_cases hym : y ∈ W
  · obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hym
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hyi⟩
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hg ⟨hy, hym⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hyi⟩

/-- It suffices to find some compact set through the limit absorbing a tail
of every row in the particular sequence under consideration. -/
theorem of_compact_tails {k : Kind} (h : ∀ (x : X) (s : ℕ → Set X),
    (∀ n, Converges x (s n)) →
      ∃ K : Set X, IsCompact K ∧ x ∈ K ∧ ∀ n, (s n \ K).Finite)
    (hK : ∀ K : Set X, IsCompact K → Space k K) : Space k X := by
  constructor
  intro x s hs hp
  obtain ⟨K, hk, hx, hd⟩ := h x s fun n ↦ (hs n).2.2
  let p : K := ⟨x, hx⟩
  let f : K → X := Subtype.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal
  let t (n : ℕ) := f ⁻¹' s n
  have ht (n) : (t n).Countable ∧ (t n).Infinite ∧ Converges p (t n) := by
    refine ⟨(hs n).1.preimage hf.injective, ?_, ?_⟩
    · intro he
      apply (hs n).2.1
      refine ((he.image f).union (hd n)).subset fun y hy ↦ ?_
      by_cases hm : y ∈ K
      · exact Or.inl ⟨⟨y, hm⟩, hy, rfl⟩
      exact Or.inr ⟨hy, hm⟩
    intro U hu
    rw [hf.isInducing.nhds_eq_comap] at hu
    obtain ⟨W, hw, hwu⟩ := mem_comap.mp hu
    exact (((hs n).2.2 _ hw).preimage hf.injective.injOn).subset fun z hz ↦
      ⟨hz.1, fun h' ↦ hz.2 (hwu h')⟩
  obtain ⟨A, hA, hc, hi, hu, hm⟩ := (hK K hk).out p t ht fun he _ _ hij ↦
    (hp he hij).preimage f
  refine ⟨f '' A, ?_, hc.image _, hi.image hf.injective.injOn, ?_, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hA hz)
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro U hU
    refine ((hu _ (hf.continuous.continuousAt.preimage_mem_nhds hU)).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hh⟩
    exact ⟨z, ⟨hz, hh⟩, rfl⟩
  have almost (n) (hn : (t n \ A).Finite) : (s n \ f '' A).Finite := by
    refine ((hn.image f).union (hd n)).subset fun y hy ↦ ?_
    by_cases hyK : y ∈ K
    · exact Or.inl ⟨⟨y, hyK⟩, ⟨hy.1, fun hz ↦ hy.2 (mem_image_of_mem _ hz)⟩, rfl⟩
    exact Or.inr ⟨hy.1, hyK⟩
  have he (n) : f '' (t n ∩ A) = s n ∩ f '' A := image_preimage_inter f A (s n)
  cases k <;> simp only [Captures] at hm ⊢
  · exact fun n ↦ almost n (hm n)
  · exact hm.mono fun n hn ↦ almost n hn
  · exact fun n ↦ he n ▸ (hm n).image hf.injective.injOn
  · simp only [← he]
    exact hm.mono fun n hn ↦ Set.Infinite.image hf.injective.injOn hn
  · simp only [← he]
    exact hm.mono fun n hn ↦ Set.Nonempty.image f hn

/-- Every α-property is determined by compact subspaces in a space
of pointwise countable type. -/
theorem of_pointwise_compact {k : Kind} (h : PointwiseCountableType X)
    (hc : ∀ K : Set X, IsCompact K → Space k K) : Space k X :=
  of_compact_tails (fun x _ hs ↦ compact_tails (h x) hs) hc

end TopologyByExample.Alpha
