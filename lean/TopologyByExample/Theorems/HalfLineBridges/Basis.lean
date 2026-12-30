/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.DisjointBasis
public import TopologyByExample.Theorems.HalfLineBridges.Rank
public import TopologyByExample.Theorems.HalfLineBridges.Space

/-!
# Compact open bases with disjoint tails

Every locally countable locally compact Hausdorff space has a basis in
which each nontrivial basic set is recursively built from pairwise disjoint
sets lower in the scattered rank.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X : Type} [TopologicalSpace X] [T2Space X] [LocallyCountableSpace X]
    [LocallyCompactSpace X]

/-- A disjoint-tail basis consisting of countable compact open sets. -/
theorem disjoint_tails :
    ∃ T : Layout X, Realizes T ∧ T.leaf = Roots.leaves X ∧
      ∀ x n, (T.K x n).Countable ∧ IsCompact (T.K x n) ∧ IsOpen (T.K x n) := by
  obtain ⟨R⟩ := Roots.available (X := X)
  refine ⟨R.layout, R.layout_basis, rfl, fun x n ↦ ?_⟩
  refine ⟨?_, (R.rows x).compact n, (R.rows x).opened n⟩
  change ((R.rows x).K n).Countable
  by_cases h : x ∈ Roots.leaves X
  · rw [R.rows_eq x, Roots.chooseRow, dite_eq_left h]
    exact countable_singleton x
  rw [R.rows_nonleaf h]
  exact (R.countable x).mono (Roots.rests h (R.earlier x) n).subset

end TopologyByExample.HalfLineBridges
