/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceBasis

/-!
# The topology of the column sequences

Bands and tails give the neighbourhoods at the two kinds of non-isolated
points. The other points have no restrictions on their neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Topology TopologicalSpace Space

variable {I : Type} (A : Data I)

/-- Openness tested separately on each compact column and at each tip. -/
def Open (W : Set A.Space) : Prop :=
  (∀ n x, base n x ∈ W → ∃ U : Set (Cube n), IsOpen U ∧ x ∈ U ∧
    ∃ k, A.band n U k ⊆ W) ∧
  ∀ i, tip i ∈ W → ∃ k, A.tail i k ⊆ W

instance : TopologicalSpace A.Space where
  IsOpen := A.Open
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, 0, subset_univ _⟩,
    fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter _ _ h f := by
    constructor
    · rintro n x ⟨ha, hb⟩
      obtain ⟨U, hu, hx, k, hk⟩ := h.1 n x ha
      obtain ⟨V, hv, hy, l, hl⟩ := f.1 n x hb
      exact ⟨U ∩ V, hu.inter hv, ⟨hx, hy⟩, max k l, subset_inter
        ((band_mono inter_subset_left (le_max_left _ _)).trans hk)
        ((band_mono inter_subset_right (le_max_right _ _)).trans hl)⟩
    rintro i ⟨ha, hb⟩
    obtain ⟨k, hk⟩ := h.2 i ha
    obtain ⟨l, hl⟩ := f.2 i hb
    exact ⟨max k l, subset_inter ((tail_anti (le_max_left _ _)).trans hk)
      ((tail_anti (le_max_right _ _)).trans hl)⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro n x ⟨W, hw, hx⟩
      obtain ⟨U, hu, hu', k, hk⟩ := (h W hw).1 n x hx
      exact ⟨U, hu, hu', k, hk.trans (subset_sUnion_of_mem hw)⟩
    rintro i ⟨W, hw, hi⟩
    obtain ⟨k, hk⟩ := (h W hw).2 i hi
    exact ⟨k, hk.trans (subset_sUnion_of_mem hw)⟩

theorem isOpen_iff {W : Set A.Space} : IsOpen W ↔ A.Open W := Iff.rfl

/-- The private sequence terms are isolated. -/
theorem isOpen_term (i : I) (n : ℕ) : IsOpen ({term i n} : Set A.Space) := by
  rw [isOpen_iff]
  simp [Open]

/-- Every tail is open. -/
theorem isOpen_tail (i : I) (k : ℕ) : IsOpen (A.tail i k) := by
  rw [isOpen_iff]
  refine ⟨fun _ _ h ↦ (base_notMem_tail h).elim, ?_⟩
  intro j h
  obtain rfl := tip_mem_tail.mp h
  exact ⟨k, Subset.rfl⟩

/-- Bands over open sets are open. -/
theorem isOpen_band {n : ℕ} {U : Set (Cube n)} (h : IsOpen U) (k : ℕ) :
    IsOpen (A.band n U k) := by
  rw [isOpen_iff]
  refine ⟨?_, fun _ hi ↦ (tip_notMem_band hi).elim⟩
  intro m x hx
  obtain rfl := column_of_base_mem hx
  exact ⟨U, h, base_mem_band.mp hx, k, Subset.rfl⟩

variable {A} {W : Set A.Space} {n : ℕ} {x : Cube n} {i : I}

theorem band_of_open (hw : IsOpen W) (hx : base n x ∈ W) :
    ∃ U : Set (Cube n), IsOpen U ∧ x ∈ U ∧ ∃ k, A.band n U k ⊆ W :=
  ((A.isOpen_iff).mp hw).1 n x hx

theorem tail_of_open (hw : IsOpen W) (hi : tip i ∈ W) :
    ∃ k, A.tail i k ⊆ W :=
  ((A.isOpen_iff).mp hw).2 i hi

end TopologyByExample.ColumnSequences.Data
