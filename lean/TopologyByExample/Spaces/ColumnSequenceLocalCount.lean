/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceLocalCompact
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Countable neighbourhoods in column sequence spaces

Countable bands leave only countably many exceptional labels. A single
eventual bound on the heights of those labels suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Filter Topology TopologicalSpace Space CardinalCharacteristics

variable {I : Type} {A : Data I}

/-- A countable band over every compact column. -/
def CountableBands (A : Data I) : Prop := ∀ n, ∃ k, (A.band n univ k).Countable

/-- The countable neighbourhood criterion. -/
theorem locallyCountable_iff (A : Data I) : LocallyCountableSpace A.Space ↔ A.CountableBands := by
  constructor
  · intro h n
    choose V hv hc using fun x : Cube n ↦ h.out (base n x)
    let W := ⋃ x, interior (V x)
    have hw : IsOpen W := isOpen_iUnion fun x ↦ isOpen_interior
    have hs (x : Cube n) (_ : x ∈ (univ : Set (Cube n))) : base n x ∈ W :=
      mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hv x)⟩
    obtain ⟨U, k, _, hu, hk⟩ := compact_band isCompact_univ hw hs
    exact ⟨k, (countable_iUnion fun x ↦ (hc x).mono interior_subset).mono
      ((band_mono hu le_rfl).trans hk)⟩
  refine fun h ↦ ⟨fun p ↦ ?_⟩
  cases p with
  | base n x =>
    obtain ⟨k, hk⟩ := h n
    exact ⟨_, (A.isOpen_band isOpen_univ k).mem_nhds (base_mem_band.mpr (mem_univ x)), hk⟩
  | tip i =>
    exact ⟨_, (A.isOpen_tail i 0).mem_nhds (tip_mem_tail.mpr rfl),
      ((to_countable _).image _).insert _⟩
  | term i n => exact ⟨_, (A.isOpen_term i n).mem_nhds rfl, countable_singleton _⟩

/-- Finite high levels give countable bands. -/
theorem FiniteLevels.countableBands (h : A.FiniteLevels) : A.CountableBands := by
  intro n
  obtain ⟨k, hk⟩ := h n
  have hc : (⋃ m ∈ Ioi k, A.level n m).Countable :=
    (to_countable _).biUnion fun m hm ↦ (hk m hm).countable
  refine ⟨k, ((countable_range (base n)).union hc).mono ?_⟩
  rintro _ (⟨x, _, rfl⟩ | ⟨i, ⟨_, hi⟩, rfl⟩)
  · exact Or.inl (mem_range_self x)
  exact Or.inr (mem_iUnion₂.mpr ⟨_, hi, i, rfl, rfl⟩)

/-- A countable band in each column suffices for an eventual bound. -/
theorem CountableBands.bounded (h : A.CountableBands) : A.Bounded := by
  choose k hk using h
  let E := ⋃ n, {i | k n < A.height i n}
  have he : E.Countable := by
    refine countable_iUnion fun n ↦ ?_
    have hi : Function.Injective (fun i ↦ (term i n : A.Space)) := fun _ _ h ↦ (Space.term.inj h).1
    exact ((hk n).preimage hi).mono fun i h ↦ term_mem_band.mpr ⟨mem_univ _, h⟩
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable (he.image A.height)
  refine ⟨fun n ↦ max (k n) (g n), fun i ↦ ?_⟩
  by_cases hi : i ∈ E
  · exact (hg _ (mem_image_of_mem _ hi)).mono fun n hn ↦ hn.trans (le_max_right _ _)
  exact Eventually.of_forall fun n ↦ (le_of_not_gt fun h ↦
    hi (mem_iUnion.mpr ⟨n, h⟩)).trans (le_max_left _ _)

end TopologyByExample.ColumnSequences.Data
