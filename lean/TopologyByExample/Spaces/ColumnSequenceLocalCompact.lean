/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceMetacompact
public import TopologyByExample.Spaces.ColumnSequenceSigma

/-!
# Compact neighbourhoods and levels

A compact neighbourhood of the whole column controls all its high levels.
Conversely, finite high levels make the corresponding band compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Filter Topology TopologicalSpace Space

variable {I : Type} (A : Data I)

/-- In each column all sufficiently high levels are finite. -/
def FiniteLevels : Prop := ∀ n, ∃ k, ∀ m > k, (A.level n m).Finite

/-- A compact neighbourhood of a column contains all sufficiently high levels. -/
theorem finiteLevels_of_locallyCompact (h : WeaklyLocallyCompactSpace A.Space) :
    A.FiniteLevels := by
  intro n
  obtain ⟨K, hc, hs⟩ := exists_compact_superset (isCompact_range (A.continuous_base n))
  obtain ⟨U, k, _, hu, hk⟩ := compact_band (n := n) isCompact_univ isOpen_interior
    (fun x _ ↦ hs (mem_range_self x))
  refine ⟨k, fun m hm ↦ ?_⟩
  obtain ⟨hl, hd⟩ := A.level_profile n m
  apply IsCompact.finite _ hd
  apply hc.of_isClosed_subset hl
  rintro _ ⟨i, hi, rfl⟩
  exact interior_subset (hk (term_mem_band.mpr ⟨hu (mem_univ _), hm.trans_eq (Eq.symm hi)⟩))

/-- Finite high levels make the band compact. -/
theorem compact_high_band {n k : ℕ} (h : ∀ m > k, (A.level n m).Finite) :
    IsCompact (A.band n univ k) := by
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  have hs : range (base n : Cube n → A.Space) ⊆ A.band n univ k := by
    rintro _ ⟨x, rfl⟩
    exact base_mem_band.mpr (mem_univ x)
  obtain ⟨T, ht⟩ := (isCompact_range (A.continuous_base n)).elim_finite_subcover U ho (hs.trans hc)
  let V := ⋃ i ∈ T, U i
  have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
  obtain ⟨W, l, _, hw, hl⟩ := compact_band (n := n) isCompact_univ hv
    (fun x _ ↦ ht (mem_range_self x))
  have hf : (A.band n univ k \ V).Finite := by
    refine ((finite_Ioc k l).biUnion fun m hm ↦ h m hm.1).subset ?_
    rintro _ ⟨(⟨x, _, rfl⟩ | ⟨i, ⟨_, hi⟩, rfl⟩), hx⟩
    · exact (hx (ht (mem_range_self x))).elim
    have hm : A.height i n ≤ l :=
      le_of_not_gt fun he ↦ hx (hl (term_mem_band.mpr ⟨hw (mem_univ _), he⟩))
    exact mem_iUnion₂.mpr ⟨_, ⟨hi, hm⟩, i, rfl, rfl⟩
  obtain ⟨S, hp⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨T ∪ S, fun x hx ↦ ?_⟩
  by_cases h' : x ∈ V
  · obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp h'
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hu⟩
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (hp ⟨hx, h'⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hu⟩

/-- The compact neighbourhood criterion. -/
theorem weaklyLocallyCompact_iff : WeaklyLocallyCompactSpace A.Space ↔ A.FiniteLevels := by
  refine ⟨A.finiteLevels_of_locallyCompact, fun h ↦ ⟨fun x ↦ ?_⟩⟩
  cases x with
  | base n x =>
    obtain ⟨k, hk⟩ := h n
    exact ⟨_, A.compact_high_band hk,
      (A.isOpen_band isOpen_univ k).mem_nhds (base_mem_band.mpr (mem_univ x))⟩
  | tip i =>
    exact ⟨_, A.compact_tail i, (A.isOpen_tail i 0).mem_nhds (tip_mem_tail.mpr rfl)⟩
  | term i n =>
    exact ⟨_, isCompact_singleton, (A.isOpen_term i n).mem_nhds rfl⟩

end TopologyByExample.ColumnSequences.Data
