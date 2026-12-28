/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestPermutations
public import TopologyByExample.Spaces.FiniteTestMetric
public import TopologyByExample.Spaces.FiniteTestUncountable
public import TopologyByExample.Spaces.FiniteTestGeneral
public import TopologyByExample.Theorems.LeafBundle032
public import TopologyByExample.Theorems.CompactOpenShifts

/-!
# Compact-open homeomorphism groups of finite test spaces

Uncountably many tests guarantee scatteredness and anticompactness.
For countably many tests the dense set of isolated points gives a
metrizable obstruction instead.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

open Classical in
/-- The height of a blank row, extended by zero elsewhere. -/
def blankHeight : D.Space → ℝ
  | tip _ => 0
  | row r => if r.graph = ∅ then r.height else 0

theorem unbounded_height : ¬ BddAbove (range D.blankHeight) := by
  rintro ⟨b, hb⟩
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have he : D.blankHeight (D.blank n) = (n : ℝ) := by
    classical
    change (if (∅ : Finset (D.I × D.K)) = ∅ then (n : ℝ) else 0) = _
    exact ite_eq_left rfl
  exact hn.not_ge (hb (show (n : ℝ) ∈ range D.blankHeight from ⟨D.blank n, he⟩))

variable [Nonempty D.I]

theorem continuous_blankHeight : Continuous D.blankHeight := by
  classical
  obtain ⟨i⟩ := ‹Nonempty D.I›
  rw [continuous_def]
  intro U _
  refine D.open_iff.mpr fun y hy ↦ ⟨{i}, 0, ?_⟩
  rintro (z | r) hx
  · exact hy
  have h : r.graph ≠ ∅ := Finset.ne_empty_iff_nonempty.mpr
    ⟨_, hx.2 i (Finset.mem_singleton_self i)⟩
  change D.blankHeight (row r) ∈ U
  rw [blankHeight, ite_eq_right h]
  exact hy

theorem not_pseudocompact : ¬ PseudocompactSpace D.Space :=
  fun h ↦ D.unbounded_height (h.bddAbove_and_bddBelow_range
    ⟨_, D.continuous_blankHeight⟩).1

theorem not_compact : ¬ CompactSpace D.Space :=
  fun _ ↦ D.unbounded_height (isCompact_range D.continuous_blankHeight).bddAbove

variable [Nonempty D.Y]

theorem compact_open : CompactOpenHomeoGroup D.Space ↔ Uncountable D.I := by
  constructor
  · intro h
    by_contra! hc
    have := D.metrizable hc
    exact D.not_compact (CompactOpenShifts.compactSpace_of_dense_isolated
      D.dense_isolated D.not_discrete)
  intro h
  have := D.scattered
  have := D.anticompact h
  exact HomeoGroups.scattered_anticompact_compactOpenHomeoGroup

end TopologyByExample.FiniteTests.Data
