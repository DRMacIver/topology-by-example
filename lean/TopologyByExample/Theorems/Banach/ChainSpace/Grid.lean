/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ChainSpace.ChainDual
import Mathlib.Analysis.Normed.Module.Span
import Mathlib.Topology.Algebra.Module.Basic

/-!
# The chain space of the grid

With the product order on the natural-number grid, every upper cone
has complement covered by finitely many rows and columns. Thus all
vectors have small tails and the chain space is reflexive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Banach.ChainSpace

/-- The unit vectors span a dense subspace when all vectors have small tails. -/
theorem dense_span_single {I : Type*} [PartialOrder I]
    (h : ∀ x : ChainSpace I, SmallTails x univ) :
    Dense (Submodule.span ℝ (range (single (I := I))) : Set (ChainSpace I)) := by
  intro x
  refine mem_closure_of_tendsto (h x).tendsto_truncate (Filter.Eventually.of_forall fun s ↦ ?_)
  exact Submodule.sum_mem _ fun i _ ↦ Submodule.smul_mem _ _ (Submodule.subset_span
    (mem_range_self i))

/-- Countably many coordinates suffice for separability under the tail condition. -/
theorem separableSpace_of_smallTails {I : Type*} [PartialOrder I] [Countable I]
    (h : ∀ x : ChainSpace I, SmallTails x univ) : SeparableSpace (ChainSpace I) := by
  have hs := ((countable_range (single (I := I))).isSeparable.span (R := ℝ)).closure
  exact isSeparable_univ_iff.mp (hs.mono fun y _ ↦ dense_span_single h y)

/-- The grid with its product order has the small tail property. -/
theorem smallTails_grid (x : ChainSpace (ℕ × ℕ)) : SmallTails x univ := by
  apply smallTails_univ
  rintro ⟨a, b⟩
  let row (i : ℕ) : Set (ℕ × ℕ) := {p | p.1 = i}
  let col (j : ℕ) : Set (ℕ × ℕ) := {p | p.2 = j}
  have hr : SmallTails x (⋃ i ∈ Finset.range a, row i) := by
    refine smallTails_biUnion _ _ fun i _ ↦ smallTails_of_isChain _ ?_
    rintro ⟨k, l⟩ (hk : k = i) ⟨m, n⟩ (hm : m = i) -
    subst k m
    exact (le_total l n).imp (fun h ↦ ⟨le_rfl, h⟩) (fun h ↦ ⟨le_rfl, h⟩)
  have hc : SmallTails x (⋃ j ∈ Finset.range b, col j) := by
    refine smallTails_biUnion _ _ fun j _ ↦ smallTails_of_isChain _ ?_
    rintro ⟨k, l⟩ (hl : l = j) ⟨m, n⟩ (hn : n = j) -
    subst l n
    exact (le_total k m).imp (fun h ↦ ⟨h, le_rfl⟩) (fun h ↦ ⟨h, le_rfl⟩)
  refine (hr.union hc).mono ?_
  rintro ⟨i, j⟩ hij
  rcases lt_or_ge i a with hi | hi
  · exact Or.inl (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr hi, rfl⟩)
  · have hj : j < b := lt_of_not_ge fun h ↦ hij ⟨hi, h⟩
    exact Or.inr (mem_iUnion₂.mpr ⟨j, Finset.mem_range.mpr hj, rfl⟩)

/-- The chain space of the grid is reflexive. -/
theorem isReflexive_grid : IsReflexive (ChainSpace (ℕ × ℕ)) :=
  isReflexive_of_smallTails smallTails_grid

instance : CompleteSpace (ChainSpace (ℕ × ℕ)) := isReflexive_grid.completeSpace

instance : SeparableSpace (ChainSpace (ℕ × ℕ)) := separableSpace_of_smallTails smallTails_grid

end TopologyByExample.Banach.ChainSpace
