/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteRowLimits
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Three families of limits on cofinite rows

Use either one point for each sequence of rows or many points each
attached to all the rows. With just one row the second construction
is hyperconnected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.RowLimits

open Space

/-- The index set for the large examples. -/
abbrev Index := Set (Set ℝ)

/-- A point over every sequence of rows. -/
abbrev Sparse := SequenceTips Index

/-- Many rows with tips shared by every row. -/
abbrev Shared := Space (fun _ : Index ↦ (univ : Set Index))

/-- One row with many tips. -/
abbrev Single := Space (fun _ : Index ↦ (univ : Set Unit))

private theorem index_large : 2 ^ 𝔠 < #Index := by
  rw [show Index = Set (Set ℝ) from rfl, mk_set, mk_set, mk_real]
  exact cantor _

private instance : Uncountable Index := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans index_large)

/-- Different rows give disjoint open sets in the sequence example. -/
theorem sparse_not_ccc :
    ¬ (∀ T : Set (Set Sparse), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) := not_ccc

/-- The canonical cover by countable sets has no countable subfamily of full star. -/
theorem sparse_not_starLindelof : ¬ StarCover.StarLindelof Sparse := not_starLindelof

/-- Different rows give disjoint open sets even with shared tips. -/
theorem shared_not_ccc :
    ¬ (∀ T : Set (Set Shared), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) := not_ccc

/-- The rows alone exceed the cardinal bound. -/
theorem sparse_large : ¬ #Sparse ≤ 2 ^ 𝔠 :=
  (index_large.trans_le (mk_le_of_injective (f := fun i ↦ (row i 0 : Sparse))
    (fun _ _ h ↦ (row.inj h).1))).not_ge

/-- Choosing the tip indexed by the sequence of selected rows suffices. -/
theorem sparse_compactBounded : CompactBoundedSpace Sparse :=
  compactBounded (fun _ ↦ range_nonempty _) (fun f ↦ ⟨f, subset_rfl⟩)

/-- Taking one selection in each chosen row at increasing levels gives convergence. -/
theorem sparse_selectivelySequential : SelectivelySequentiallyPseudocompactSpace Sparse :=
  selectivelySequential (fun _ ↦ range_nonempty _) (fun f ↦ ⟨f, subset_rfl⟩)

variable {I : Type}

/-- The tips alone exceed the cardinal bound. -/
theorem shared_large : ¬ #(Space (fun _ : Index ↦ (univ : Set I))) ≤ 2 ^ 𝔠 :=
  (index_large.trans_le (mk_le_of_injective (f := tip) (fun _ _ ↦ tip.inj))).not_ge

/-- Any one tip suffices for a convergent selection. -/
theorem shared_compactBounded [Nonempty I] :
    CompactBoundedSpace (Space (fun _ : Index ↦ (univ : Set I))) :=
  compactBounded (fun _ ↦ univ_nonempty) (fun _ ↦ ⟨∅, subset_univ _⟩)

/-- A convergent selection exists for every sequence of nonempty open sets. -/
theorem shared_selectivelySequential [Nonempty I] :
    SelectivelySequentiallyPseudocompactSpace (Space (fun _ : Index ↦ (univ : Set I))) :=
  selectivelySequential (fun _ ↦ univ_nonempty) (fun _ ↦ ⟨∅, subset_univ _⟩)

end TopologyByExample.RowLimits
