/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceParameters
public import TopologyByExample.Spaces.ColumnSequenceDominating

/-!
# Truncating a dominating family to the first uncountable ordinal

This single choice of the parameters needs no extra assumptions. It
exhibits different separation properties under different hypotheses on
the bounding and dominating numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Filter Topology TopologicalSpace Cardinal CardinalCharacteristics

/-- Positions in a dominating list of least possible cardinality. -/
abbrev DomIndex := dominatingNumber.ord.ToType

/-- A dominating sequence indexed by the initial ordinal of the dominating number. -/
theorem exists_list : ∃ F : DomIndex → ℕ → ℕ, IsDominating (range F) := by
  obtain ⟨D, hd, he⟩ := exists_dominating_cardinal_eq
  have ha : #DomIndex = #D := by rw [he, mk_toType, card_ord]
  obtain ⟨e⟩ := Cardinal.eq.mp ha
  refine ⟨fun i ↦ (e i).val, ?_⟩
  intro g
  obtain ⟨f, hf, hg⟩ := hd g
  obtain ⟨i, hi⟩ := e.surjective ⟨f, hf⟩
  exact ⟨f, ⟨i, congrArg Subtype.val hi⟩, hg⟩

theorem index_le : Ordinal.omega 1 ≤ dominatingNumber.ord := by
  rw [← Cardinal.ord_aleph, Cardinal.ord_le_ord]
  exact aleph_one_le_boundingNumber.trans boundingNumber_le_dominatingNumber

/-- The first ω₁ positions in the list. -/
def prefixIndex (i : OmegaOne) : DomIndex :=
  Ordinal.ToType.mk ⟨i.toOrd, (OmegaOne.toOrd_lt_omega_one i).trans_le index_le⟩

/-- These exhaust the index set if the dominating number is ℵ₁. -/
theorem prefixIndex_surjective (h : dominatingNumber = ℵ₁) : Function.Surjective prefixIndex := by
  intro i
  obtain ⟨j, rfl⟩ := Ordinal.ToType.mk.surjective i
  have hj : j.val < Ordinal.omega 1 := by
    rw [← Cardinal.ord_aleph, ← h]
    exact j.property
  refine ⟨OmegaOne.mk ⟨j.val, hj⟩, Ordinal.ToType.mk.injective.eq_iff.mpr ?_⟩
  exact Subtype.ext (OmegaOne.toOrd_mk _)

/-- The matrix from these initial segments, for a fixed dominating list. -/
def truncated : Data OmegaOne := initialSegments (exists_list.choose ∘ prefixIndex)

/-- A dominating list of length ℵ₁ gives finite separation without metrizability. -/
theorem prefix_dominating (h : dominatingNumber = ℵ₁) :
    truncated.FiniteTest ∧ ¬truncated.Bounded := by
  apply initialSegments_profile
  rw [(prefixIndex_surjective h).range_comp]
  exact exists_list.choose_spec

/-- At a larger bounding number the example is metrizable. -/
theorem prefix_bounded (h : boundingNumber ≠ ℵ₁) : truncated.Bounded := by
  apply truncated.bounded_of_small
  rw [mk_index]
  exact lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm h)

end TopologyByExample.ColumnSequences
