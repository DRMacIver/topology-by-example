/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.TraceLevels
public import TopologyByExample.Theorems.CompactGameBounds
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Tactic.TypeStar
import all TopologyByExample.Theorems.CompactGameBounds
import TopologyByExample.Theorems.CoverPairs

/-!
# Compact escape from diagonal selection

In a Hausdorff k-Menger space covered by compact Gδ sets, sequences
without compact bounds admit a subsequence meeting each compact set
just finitely often. This gives compact bounds for relatively compact
sets and allows all the successful indices to escape compact sets as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ParameterizedHL

open CoverGames

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X}

private theorem miss_compact {D : Set ℕ} (hd : D ∉ compactTraces f)
    {K : Set X} (hk : IsCompact K) :
    ∃ V : Set X, IsOpen V ∧ K ⊆ V ∧ {n ∈ D | f n ∉ V}.Infinite := by
  classical
  by_contra! h
  refine hd ⟨K ∪ f '' D, isCompact_of_finite_subcover ?_, subset_union_right⟩
  intro _ W hw hc
  obtain ⟨a, ha⟩ := hk.elim_finite_subcover W hw (subset_union_left.trans hc)
  have hfin := (h _ (isOpen_biUnion fun i _ ↦ hw i) ha).image f
  obtain ⟨b, hb⟩ := hfin.isCompact.elim_finite_subcover W hw
    (fun _ ⟨i, hi, he⟩ ↦ hc (.inr ⟨i, hi.1, he⟩))
  refine ⟨a ∪ b, ?_⟩
  rw [Finset.set_biUnion_union]
  refine union_subset (ha.trans subset_union_left) ?_
  rintro _ ⟨i, hi, rfl⟩
  exact or_iff_not_imp_left.mpr fun hm ↦ hb (mem_image_of_mem _ ⟨hi, hm⟩)

private theorem countable_avoidance [LindelofSpace X] {K : Set X} (hg : IsGδ K)
    {U : Ultrafilter ℕ} (hl : ∀ x, Tendsto f (U : Filter ℕ) (𝓝 x) → x ∈ K) :
    ∃ O : ℕ → Set X, (∀ n, IsOpen (O n) ∧ f ⁻¹' O n ∉ U) ∧ Kᶜ ⊆ ⋃ n, O n := by
  have hc : IsLindelof Kᶜ := by
    obtain ⟨G, ho, he⟩ := hg.eq_iInter_nat
    rw [he, compl_iInter]
    exact isLindelof_iUnion fun i ↦ (ho i).isClosed_compl.isLindelof
  let W := {V : Set X | IsOpen V ∧ f ⁻¹' V ∉ U}
  have cover : Kᶜ ⊆ ⋃ V ∈ W, V := by
    intro x hx
    by_contra hn
    apply hx
    apply hl
    intro V hv
    obtain ⟨O, ho, hop, hxo⟩ := mem_nhds_iff.mp hv
    have hm : f ⁻¹' O ∈ U := by
      by_contra hh
      exact hn (mem_biUnion ⟨hop, hh⟩ hxo)
    exact mem_of_superset hm (preimage_mono ho)
  obtain ⟨L, hsub, hct, hcov⟩ :=
    hc.elim_countable_subcover_image (b := W) (c := id) (fun _ hv ↦ hv.1) cover
  obtain ⟨O, he⟩ := (hct.insert ∅).exists_eq_range (insert_nonempty ..)
  refine ⟨O, fun n ↦ ?_, fun x hx ↦ ?_⟩
  · have hn : O n ∈ insert ∅ L := he.symm ▸ mem_range_self n
    rcases hn with hh | hh
    · rw [hh]
      exact ⟨isOpen_empty, by simp⟩
    exact hsub hh
  obtain ⟨V, hv, hxv⟩ := mem_iUnion₂.mp (hcov hx)
  have : V ∈ range O := he ▸ mem_insert_of_mem _ hv
  obtain ⟨n, rfl⟩ := this
  exact mem_iUnion.mpr ⟨n, hxv⟩

variable [T2Space X]

/-- An open cover detecting a subsequence that escapes all compact sets. -/
theorem escape_cover (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, ∃ K : Set X, IsCompact K ∧ IsGδ K ∧ x ∈ K)
    {S : Set ℕ} (hs : S ∉ compactTraces f) :
    ∃ T ⊆ S, T.Infinite ∧ ∃ W : Set (Set X), (∀ V ∈ W, IsOpen V) ∧
      univ ⊆ ⋃₀ W ∧ ∀ V ∈ W, {n ∈ T | f n ∈ V}.Finite := by
  have : LindelofSpace X := menger_lindelof h.point_finite
  have hd := diagonal_of_compact_traces f h
  obtain ⟨U, -, hu, hpos⟩ := hd.support hs
  have step : ∃ K : Set X, IsCompact K ∧ IsGδ K ∧
      ∀ x, Tendsto f (U : Filter ℕ) (𝓝 x) → x ∈ K := by
    by_cases he : ∃ z, Tendsto f (U : Filter ℕ) (𝓝 z)
    · obtain ⟨z, hz⟩ := he
      obtain ⟨K, hk, hkg, hzk⟩ := hg z
      exact ⟨K, hk, hkg, fun x hx ↦ (tendsto_nhds_unique hz hx) ▸ hzk⟩
    exact ⟨∅, isCompact_empty, IsGδ.empty, fun x hx ↦ (he ⟨x, hx⟩).elim⟩
  obtain ⟨K, hk, hkg, hl⟩ := step
  obtain ⟨O, ho, hc⟩ := countable_avoidance hkg hl
  let R (n : ℕ) := S ∩ ⋂ i ∈ Iic n, (f ⁻¹' O i)ᶜ
  have hm : Antitone R := by
    intro m n hmn k hkn
    exact ⟨hkn.1, mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hkn.2 i (hi.trans hmn)⟩
  have hr (n : ℕ) : R n ∈ U :=
    inter_mem hu ((biInter_mem (finite_Iic n)).mpr fun i _ ↦
      Ultrafilter.compl_mem_iff_notMem.mpr (ho i).2)
  obtain ⟨D, hp, hds, hdiag⟩ := hd.diagonal R hm fun n ↦ hpos _ (hr n)
  have hdi : D.Infinite := fun hf ↦ hp (hd.finite _ hf)
  obtain ⟨V, hv, hkv, ht⟩ := miss_compact hp hk
  refine ⟨_, (sep_subset _ _).trans (hds.trans inter_subset_left), ht,
    insert V (range O), ?_, ?_, ?_⟩
  · rintro _ (rfl | ⟨i, rfl⟩)
    · exact hv
    exact (ho i).1
  · intro x _
    by_cases hx : x ∈ K
    · exact mem_sUnion.mpr ⟨V, mem_insert .., hkv hx⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
    exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_range_self i), hi⟩
  rintro _ (rfl | ⟨i, rfl⟩)
  · exact finite_empty.subset fun _ hn ↦ (hn.1.2 hn.2).elim
  obtain ⟨j, hj, hij⟩ := hdi.exists_gt i
  refine (finite_Iic j).subset fun n hn ↦ mem_Iic.mpr (le_of_not_gt fun hjn ↦ ?_)
  exact (mem_iInter₂.mp (hdiag j hj n hn.1.1 hjn).2 i (hij.le.trans j.le_succ)) hn.2

/-- Absence of a compact bound yields a subsequence escaping every relatively
compact set, with no complexity assumption on the ideal of compact traces. -/
theorem escape_relative (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, ∃ K : Set X, IsCompact K ∧ IsGδ K ∧ x ∈ K)
    {S : Set ℕ} (hs : S ∉ compactTraces f) :
    ∃ T ⊆ S, T.Infinite ∧ ∀ B : Set X, WayBelowOpen B univ → {n ∈ T | f n ∈ B}.Finite := by
  obtain ⟨T, ht, hi, W, ho, hc, hfin⟩ := escape_cover h hg hs
  refine ⟨T, ht, hi, fun B hb ↦ ?_⟩
  obtain ⟨F, hf, hff, hcov⟩ := hb.2 W ho hc
  refine (hff.biUnion (t := fun V ↦ {n ∈ T | f n ∈ V}) fun V hv ↦
    hfin V (hf hv)).subset fun n hn ↦ ?_
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (hcov hn.2)
  exact mem_biUnion hv ⟨hn.1, hx⟩

/-- Every unbounded trace contains an infinite compact-finite trace. -/
theorem escape_compact (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, ∃ K : Set X, IsCompact K ∧ IsGδ K ∧ x ∈ K)
    {S : Set ℕ} (hs : S ∉ compactTraces f) :
    ∃ T ⊆ S, T.Infinite ∧ ∀ K : Set X, IsCompact K → {n ∈ T | f n ∈ K}.Finite := by
  obtain ⟨T, ht, hi, hfin⟩ := escape_relative h hg hs
  refine ⟨T, ht, hi, fun K hk ↦ hfin K ⟨subset_univ _, fun W ho hc ↦ ?_⟩⟩
  rw [sUnion_eq_biUnion] at hc
  obtain ⟨F, hf, hff, hcov⟩ :=
    hk.elim_finite_subcover_image (b := W) (c := id) ho ((subset_univ K).trans hc)
  exact ⟨F, hf, hff, by rw [sUnion_eq_biUnion]; exact hcov⟩

/-- All levels, hence all infinite sets of hits, may escape every compact set. -/
theorem escaping_levels (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, ∃ K : Set X, IsCompact K ∧ IsGδ K ∧ x ∈ K)
    {S : Set ℕ} (hs : S ∉ compactTraces f) {d : ℕ} {D : Type} [Finite D] [Nonempty D]
    (g : Colouring d D) :
    ∃ A ⊆ S, A.Infinite ∧ (∀ K : Set X, IsCompact K → {n ∈ A | f n ∈ K}.Finite) ∧
      ∃ e, Homogeneous g A e := by
  obtain ⟨T, ht, hi, hfin⟩ := escape_compact h hg hs
  have hp : T ∉ compactTraces f := by
    rintro ⟨K, hk, hsub⟩
    exact hi ((hfin K hk).subset fun _ hn ↦ ⟨hn, hsub (mem_image_of_mem f hn)⟩)
  obtain ⟨A, ha, hpa, hh⟩ := compact_trace_levels h hp g
  exact ⟨A, ha.trans ht, fun hf ↦ hpa (compactTraces.finite _ hf),
    fun K hk ↦ (hfin K hk).subset fun _ hn ↦ ⟨ha hn.1, hn.2⟩, hh⟩

/-- Compact bounds for every relatively compact subset. -/
theorem compact_bounds (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, ∃ K : Set X, IsCompact K ∧ IsGδ K ∧ x ∈ K) : CompactBounds X := by
  intro B hb
  refine compact_of_sequence_bounds h.countable fun f hf ↦ ?_
  by_contra hn
  have hp : univ ∉ compactTraces f := by
    rintro ⟨K, hk, hsub⟩
    exact hn ⟨K, hk, by rwa [image_univ] at hsub⟩
  obtain ⟨T, -, hi, hfin⟩ := escape_relative h hg hp
  exact hi ((hfin B hb).subset fun i hi' ↦ ⟨hi', hf i⟩)

/-- The pointwise hypothesis holds, in particular, for Gδ points. -/
theorem compact_bounds_of_gdelta_points (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : CompactBounds X :=
  compact_bounds h fun x ↦ ⟨_, isCompact_singleton, hg x, rfl⟩

/-- A countable relatively compact cover suffices for σ-compactness. -/
theorem sigma_of_compact_gdelta [SigmaRelative X] (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, ∃ K : Set X, IsCompact K ∧ IsGδ K ∧ x ∈ K) : SigmaCompactSpace X :=
  (compact_bounds h hg).sigma

/-- Hemicompactness from a Markov strategy and a compact Gδ cover. -/
theorem hemi_of_compact_gdelta (h : Wins .compact .fin .current X)
    (hg : ∀ x : X, ∃ K : Set X, IsCompact K ∧ IsGδ K ∧ x ∈ K) :
    CompactTests.Hemicompact X :=
  (compact_bounds h.strategic.selection hg).hemi h

/-- With Gδ points one may use singleton compact sets in the cover. -/
theorem sigma_of_gdelta_points [SigmaRelative X] (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : SigmaCompactSpace X :=
  sigma_of_compact_gdelta h fun x ↦ ⟨_, isCompact_singleton, hg x, rfl⟩

/-- A Markov strategy gives hemicompactness if all points are Gδ. -/
theorem hemi_of_gdelta_points (h : Wins .compact .fin .current X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : CompactTests.Hemicompact X :=
  hemi_of_compact_gdelta h fun x ↦ ⟨_, isCompact_singleton, hg x, rfl⟩

end TopologyByExample.ParameterizedHL
