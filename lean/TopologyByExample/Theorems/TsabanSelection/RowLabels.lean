/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047
public import Mathlib.Order.Extension.Well
public import Mathlib.Data.Nat.Pairing

/-!
# Universal well-founded labels on rows

Partition the natural numbers into rows and prepare 𝔟 labelings. Every countable
well-founded relation can be ranked by the labels of one of these labelings, with
every required label available arbitrarily far along every row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.ScaleSets.Rows

open CardinalCharacteristics

/-- The first unpairing coordinate indexes the row. -/
def row (k : ℕ) : ℕ := k.unpair.1

/-- A choice of labels for one index with countable predecessor set. -/
theorem exists_labels (a : BoundingIndex) :
    ∃ l : ℕ → BoundingIndex, (Iio a).Countable → ∀ b < a, ∀ i N : ℕ,
      ∃ k ≥ N, row k = i ∧ l k = b := by
  by_cases h : (Iio a).Countable ∧ (Iio a).Nonempty
  · obtain ⟨e, he⟩ := h.1.exists_eq_range h.2
    refine ⟨fun k ↦ e k.unpair.2.unpair.1, fun _ b hb i N ↦ ?_⟩
    have hmem : b ∈ range e := he ▸ (show b ∈ Iio a from hb)
    obtain ⟨j, rfl⟩ := hmem
    refine ⟨Nat.pair i (Nat.pair j N),
      (Nat.right_le_pair j N).trans (Nat.right_le_pair _ _), ?_⟩
    simp only [row, Nat.unpair_pair, and_self]
  · exact ⟨fun _ ↦ a, fun hc b hb ↦ (h ⟨hc, b, hb⟩).elim⟩

/-- For a countable index a, all labels strictly below a appear in every row cofinally. -/
noncomputable def label (a : BoundingIndex) : ℕ → BoundingIndex := (exists_labels a).choose

/-- One labeling realizes ranks for a prescribed countable well-founded relation. -/
theorem realize_ranks {I : Type} [Countable I] {r : I → I → Prop} (h : WellFounded r) :
    ∃ (a : BoundingIndex) (ρ : I → BoundingIndex), (∀ x y, r x y → ρ x < ρ y) ∧
      ∀ (x : I) (i N : ℕ), ∃ k ≥ N, row k = i ∧ label a k = ρ x := by
  obtain ⟨s, hs, hwo⟩ := WellFounded.exists_well_order_ge r
  have ht : Ordinal.type s < Ordinal.type (α := BoundingIndex) (· < ·) := by
    change Ordinal.type s < Ordinal.type (α := boundingNumber.ord.ToType) (· < ·)
    rw [Ordinal.type_toType, Cardinal.lt_ord, Ordinal.card_type]
    exact Cardinal.mk_le_aleph0.trans_lt aleph0_lt_boundingNumber
  obtain ⟨e⟩ := Ordinal.type_lt_iff.mp ht
  have hc : (Iio e.top).Countable :=
    (countable_range e).mono fun _ hx ↦ e.mem_range_of_rel_top hx
  exact ⟨e.top, e, fun x y hxy ↦ e.map_rel_iff.mpr (hs x y hxy),
    fun x ↦ (exists_labels _).choose_spec hc _ (e.lt_top x)⟩

end TopologyByExample.ScaleSets.Rows
