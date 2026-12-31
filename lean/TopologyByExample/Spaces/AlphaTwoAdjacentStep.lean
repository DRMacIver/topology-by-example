/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoAdjacentMasks
public import TopologyByExample.Spaces.AlphaTwoAdjacentStrip

/-!
# Freezing a witness before each new column

The finite list of characters kills every selected value. A new character
is chosen to kill the same finite set and to handle a specified test. Then
the next column can be taken far enough along all currently required rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F)

namespace Columns

/-- A mask satisfying one request for an available row. -/
def Test (P : Set K) (i m : ℕ) (d : Char) : Prop :=
  Available P i → (∀ x ∈ P, d x = 0) ∧ ∃ j ≥ m, d (unit (i, j)) ≠ 0

/-- Finite sets of selected values and frozen characters. -/
structure State where
  /-- Index of the last column, initially zero. -/
  last : ℕ
  /-- Images of the entries selected thus far. -/
  values : Set K
  /-- Continuous characters required to vanish on the selected values. -/
  masks : Set Char
  finite_values : values.Finite
  finite_masks : masks.Finite
  cont : ∀ d ∈ masks, Continuous d
  kill : ∀ d ∈ masks, ∀ x ∈ values, d x = 0

/-- No values or characters have yet been chosen. -/
def start : State :=
  ⟨0, ∅, ∅, finite_empty, finite_empty, by simp, by simp⟩

variable {X : Type} [TopologicalSpace X] {z : X} {a : D → X} {g : X → K}

/-- Data retained in one extension of a column selection. -/
structure Next (a : D → X) (g : X → K) (U : Set X) (P : Set K) (i m : ℕ)
    (s : State) (d : Char) (t : State) : Prop where
  lt : s.last < t.last
  close : ∀ k ≤ s.last, a (k, t.last) ∈ U
  keep : s.values ⊆ t.values
  add : ∀ k ≤ s.last, g (a (k, t.last)) ∈ t.values
  retain : s.masks ⊆ t.masks
  freeze : d ∈ t.masks
  test : Test P i m d

theorem next (ha : ∀ i, Tendsto (fun j ↦ a (i, j)) atTop (𝓝 z))
    (hg : Continuous g) (hz : g z = 0) {U : Set X} (hu : U ∈ 𝓝 z)
    (P : Set K) (i m : ℕ) (s : State) : ∃ d t, Next a g U P i m s d t := by
  have hd : ∃ d : Char, Continuous d ∧ (∀ x ∈ s.values, d x = 0) ∧ Test P i m d := by
    by_cases h : Available P i
    · obtain ⟨j, hj, d, hd, hk, hn⟩ := h.finite s.finite_values m
      exact ⟨d, hd, fun x hx ↦ hk x (.inr hx),
        fun _ ↦ ⟨fun x hx ↦ hk x (.inl hx), j, hj, hn⟩⟩
    exact ⟨0, continuous_const, fun _ _ ↦ rfl, fun h' ↦ (h h').elim⟩
  obtain ⟨d, hd, hk, ht⟩ := hd
  let L := insert d s.masks
  have hl : L.Finite := s.finite_masks.insert _
  have hc : ∀ c ∈ L, Continuous c := forall_mem_insert.mpr ⟨hd, s.cont⟩
  have hp (k : ℕ) :
      ∀ᶠ j in atTop, a (k, j) ∈ U ∧ ∀ c ∈ L, c (g (a (k, j))) = 0 := by
    refine ((ha k).eventually hu).and ((eventually_all_finite hl).mpr fun c h ↦ ?_)
    have hv := ((hc c h).tendsto' 0 0 (map_zero _)).comp ((hg.tendsto' z 0 hz).comp (ha k))
    exact hv (show {(0 : F)} ∈ 𝓝 (0 : F) from by rw [nhds_discrete]; exact mem_pure.mpr rfl)
  obtain ⟨j, hj, he⟩ := ((eventually_gt_atTop s.last).and
    ((eventually_all_finite (finite_Iic s.last)).mpr fun k _ ↦ hp k)).exists
  let B := (fun k ↦ g (a (k, j))) '' Iic s.last
  have hB : B.Finite := (finite_Iic _).image _
  have hkill : ∀ c ∈ L, ∀ x ∈ s.values ∪ B, c x = 0 := by
    rintro c hc x (hx | ⟨k, h, rfl⟩)
    · exact (forall_mem_insert.mpr ⟨hk, s.kill⟩) c hc x hx
    exact (he k h).2 c hc
  refine ⟨d, ⟨j, _, L, s.finite_values.union hB, hl, hc, hkill⟩, hj,
    fun k h ↦ (he k h).1, subset_union_left, fun k h ↦ .inr ⟨k, h, rfl⟩,
    subset_insert _ _, mem_insert _ _, ht⟩

end Columns

end TopologyByExample.Alpha.CompactRamsey
