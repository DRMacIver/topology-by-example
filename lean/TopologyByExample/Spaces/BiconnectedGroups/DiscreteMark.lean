/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Spaces.BiconnectedGroups.Parabola

/-!
# Closed discrete sets from prescribed coordinates

Some stages introduce markers. At each coordinate the markers whose stages receive no
request must lie above a threshold chosen using one element of the initial subgroup.
Every group element lies strictly below the threshold somewhere, so has a neighbourhood
meeting only finitely many markers. Repeating a single negative request distinguishes
markers from one another.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.BiconnectedGroups

/-- At most four stages have requests at any given coordinate. -/
theorem finite_wish (i : Coordinate) : {a | wish i a ≠ none}.Finite := by
  refine ((((finite_singleton i.2.2.2.2.1.1).insert
    i.2.2.2.1.1).insert i.2.2.1.1).insert i.2.1.1).subset ?_
  intro a ha
  by_contra hn
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
  exact ha (by simp [wish, hn.1, hn.2.1, hn.2.2.1, hn.2.2.2])

private theorem negative_coordinate {x : Coordinate → ℝ × ℝ}
    {a : Stage} {r : ℝ} (h : Honours parabola x a r) :
    ∃ i, parabola (x i) < 0 ∧ ∀ b, b ≠ a → wish i b = none := by
  obtain ⟨E, hE, he⟩ := h
  let k : Request := (a, r, false)
  let idx (p : ℝ) : Coordinate := (∅, k, k, k, k, p)
  have hi : Injective idx := fun _ _ h ↦ congrArg (fun i : Coordinate ↦ i.2.2.2.2.2) h
  obtain ⟨p, hp⟩ := not_subset.mp (show ¬(univ : Set ℝ) ⊆ idx ⁻¹' E
    from fun h ↦ not_countable_univ ((hE.preimage hi).mono h))
  refine ⟨idx p, he _ hp.2 false (by simp [wish, idx, k]), ?_⟩
  intro b hb
  simp [wish, idx, k, hb]

/-- Free coordinates of a marker must lie above both the parabola and the designated
value of the initial subgroup, with a margin of one. -/
def discreteOpen (u : Coordinate → Coordinate → ℝ × ℝ) (i : Coordinate) : Set (ℝ × ℝ) :=
  {x | max 0 (parabola (u i i)) + 1 < parabola x}

/-- The condition for a marker at a single coordinate is open. -/
theorem discreteOpen_open (u : Coordinate → Coordinate → ℝ × ℝ) (i : Coordinate) :
    IsOpen (discreteOpen u i) :=
  isOpen_lt continuous_const continuous_parabola

/-- A point sufficiently high on the vertical axis satisfies the condition. -/
theorem discreteOpen_nonempty (u : Coordinate → Coordinate → ℝ × ℝ) (i : Coordinate) :
    (discreteOpen u i).Nonempty := by
  refine ⟨(0, max 0 (parabola (u i i)) + 3), ?_⟩
  simp [discreteOpen, parabola]
  linarith

/-- Markers introduced at distinct stages form a closed discrete copy of the indexing set. -/
theorem marker_closed_discrete (G : Space (ℝ × ℝ)) (s : ℝ ↪ Stage) (p : ℝ → G)
    (u : Coordinate → Coordinate → ℝ × ℝ)
    (hp : ∀ a i, wish i (s a) = none → (p a).val i ∈ discreteOpen u i)
    (hh : ∀ a, ∃ r, Honours parabola (p a).val (s a) r)
    (hg : ∀ x : G, x.val ∈ range u ∨ ∃ a r, Honours parabola x.val a r) :
    Injective p ∧ IsClosed (range p) ∧ DiscreteTopology (range p) := by
  have hpos (i : Coordinate) : 0 < max 0 (parabola (u i i)) + 1 :=
    add_pos_of_nonneg_of_pos (le_max_left _ _) zero_lt_one
  constructor
  · intro a b hab
    by_contra hne
    obtain ⟨r, hr⟩ := hh a
    obtain ⟨i, hi, hi'⟩ := negative_coordinate hr
    rw [hab] at hi
    exact hi.not_ge ((hpos i).trans (hp b i (hi' _ (s.injective.ne (Ne.symm hne))))).le
  rw [← isDiscrete_iff_discreteTopology, ← compl_mem_codiscrete_iff,
    Filter.codiscrete, codiscreteWithin_iff_locallyFiniteComplementWithin]
  intro x _
  obtain ⟨i, hi⟩ : ∃ i, parabola (x.val i) < max 0 (parabola (u i i)) + 1 := by
    rcases hg x with ⟨i, he⟩ | ⟨a, r, hr⟩
    · refine ⟨i, ?_⟩
      rw [he]
      exact (le_max_right _ _).trans_lt (lt_add_one _)
    · obtain ⟨i, hi, -⟩ := negative_coordinate hr
      exact ⟨i, hi.trans (hpos i)⟩
  let U := {y : G | parabola (y.val i) < max 0 (parabola (u i i)) + 1}
  have ho : IsOpen U := isOpen_lt
    (continuous_parabola.comp ((continuous_apply i).comp continuous_subtypeVal)) continuous_const
  refine ⟨U, ho.mem_nhds hi, ?_⟩
  rw [← compl_eq_univ_sdiff, compl_compl]
  refine (((finite_wish i).preimage s.injective.injOn).image p).subset ?_
  rintro _ ⟨hy, a, rfl⟩
  exact ⟨a, fun he ↦ (show parabola ((p a).val i) < _ from hy).asymm (hp a i he), rfl⟩

end TopologyByExample.BiconnectedGroups
