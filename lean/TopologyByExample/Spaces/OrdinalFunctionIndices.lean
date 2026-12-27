/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionCuts

/-!
# Size and successors of the indexing ordinal

The order of the open ordinal has no last point. Each successor is
isolated in its one-point compactification.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal _root_.OnePoint Order

variable {α : Ordinal.{0}}

theorem index_size : #(Index α) = aleph α := InitialOrdinal.cardinality

theorem domain_size : #(Domain α) = aleph α := by
  change #(Option (Index α)) = _
  rw [mk_option, index_size, add_one_eq (aleph0_le_aleph α)]

scoped instance index_infinite : Infinite (Index α) :=
  infinite_iff.mpr (index_size.symm ▸ aleph0_le_aleph _)

/-- The initial ordinal has a least element. -/
scoped instance indexBottom : OrderBot (Index α) := WellFoundedLT.toOrderBot _

/-- The successor order inherited from the well-order on the index. -/
scoped instance indexSuccessor : SuccOrder (Index α) :=
  SuccOrder.ofLinearWellFoundedLT _

scoped instance index_no_max : NoMaxOrder (Index α) := by
  constructor
  intro i
  by_contra! h
  have he : Iic i = Set.univ := eq_univ_of_forall h
  have := InitialOrdinal.mk_Iic_lt (aleph0_le_aleph _) i
  rw [he, mk_univ, index_size] at this
  exact this.false

/-- Consecutive points are separated by exactly one cut. -/
theorem cut_pair (i a : Index α) :
    ¬((i : Domain α) ∈ cut a ↔ (↑(succ i) : Domain α) ∈ cut a) ↔ i = a := by
  rw [mem_cut, mem_cut, succ_le_iff]
  exact ⟨fun h ↦ le_antisymm (le_of_not_gt fun h' ↦
    h (iff_of_false h'.not_ge (not_lt_of_ge h'.le))) (le_of_not_gt fun h' ↦
      h (iff_of_true h'.le h')), fun h he ↦ (he.mp h.le).ne h⟩

theorem uncountable_index (h : 0 < α) : Uncountable (Index α) := by
  rw [← aleph0_lt_mk_iff, index_size, ← aleph_zero, aleph_lt_aleph]
  exact h

theorem countable_domain : Countable (Domain 0) := by
  rw [← mk_le_aleph0_iff, domain_size, aleph_zero]

end TopologyByExample.OrdinalFunction
