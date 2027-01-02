/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMemory.Tails
public import Mathlib.Tactic.TFAE

/-!
# The memory dichotomy

A schedule with an infinite independent set gives exactly Markov
strength, for each payoff separately. Every other schedule gives
full strength and identifies all the payoffs. In particular a
growing window of recent moves and a growing initial segment of
the past can have different strengths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Memory

open Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {R : ℕ → ℕ → Prop}

/-- The three versions requiring eventual containment have equal
strength for every fixed schedule. -/
theorem sequence_tests (R : ℕ → ℕ → Prop) (x : X) :
    List.TFAE [Sequence R x, Uniform R x, Batches R x,
      History x ∧ (Independent R → Markov x)] := by
  tfae_have 2 → 1 := Uniform.sequence
  tfae_have 3 → 2 := Batches.uniform
  tfae_have 1 → 4 := fun h ↦ ⟨h.history, h.markov⟩
  tfae_have 4 → 3 := by
    rintro ⟨hh, hm⟩
    by_cases h : Independent R
    · exact batches_of_markov R (hm h)
    exact batches_of_history hh h
  tfae_finish

/-- With the finite-exception payoff the condition in the Markov
case is countable control of set convergence. -/
theorem range_tests (R : ℕ → ℕ → Prop) (x : X) :
    List.TFAE [Ranges R x, Union R x,
      History x ∧ (Independent R → CountablyTested x univ)] := by
  tfae_have 2 → 1 := Union.ranges
  tfae_have 1 → 3 := fun h ↦ ⟨h.history, fun hr ↦ (h.markov hr).tested⟩
  tfae_have 3 → 2 := by
    rintro ⟨hh, hm⟩
    by_cases h : Independent R
    · exact union_of_rangeMarkov R (rangeMarkov_iff.mpr (hm h))
    exact (batches_of_history hh h).uniform.union
  tfae_finish

/-- With infinitely many mutually invisible innings there is no
improvement over Markov strategies. -/
theorem markov (h : Independent R) (x : X) :
    List.TFAE [Sequence R x, Uniform R x, Batches R x, Markov x] ∧
    List.TFAE [Ranges R x, Union R x, RangeMarkov x, CountablyTested x univ] := by
  constructor
  · tfae_have 1 → 4 := fun hw ↦ hw.markov h
    tfae_have 4 → 3 := batches_of_markov R
    tfae_have 3 → 2 := Batches.uniform
    tfae_have 2 → 1 := Uniform.sequence
    tfae_finish
  tfae_have 1 → 3 := fun hw ↦ hw.markov h
  tfae_have 3 ↔ 4 := rangeMarkov_iff
  tfae_have 3 → 2 := union_of_rangeMarkov R
  tfae_have 2 → 1 := Union.ranges
  tfae_finish

/-- In the complementary case full memory and all five objectives
have exactly the same strength. -/
theorem full (h : ¬Independent R) (x : X) :
    List.TFAE [Sequence R x, Uniform R x, Batches R x, Ranges R x, Union R x, History x] := by
  tfae_have 1 → 6 := Sequence.history
  tfae_have 6 → 3 := fun hh ↦ batches_of_history hh h
  tfae_have 3 → 2 := Batches.uniform
  tfae_have 2 → 1 := Uniform.sequence
  tfae_have 2 → 5 := Uniform.union
  tfae_have 5 → 4 := Union.ranges
  tfae_have 4 → 6 := Ranges.history
  tfae_finish

/-- Forgetting every fixed move eventually, however late, is enough
to reduce the schedule to Markov strength. -/
theorem independent_of_forget (h : ∀ i, ∀ᶠ n in atTop, ¬ R i n) : Independent R := by
  by_contra hn
  obtain ⟨T, -, hi, ht⟩ := clique hn infinite_univ
  obtain ⟨i, hit⟩ := hi.nonempty
  have hf : ∃ᶠ n in atTop, n ∈ T := Nat.frequently_atTop_iff_infinite.mpr hi
  obtain ⟨j, hj, hlt, he⟩ := (hf.and_eventually ((eventually_gt_atTop i).and (h i))).exists
  exact he (ht _ hit _ hj hlt)

/-- Seeing every fixed move eventually, however slowly, suffices for
full strength. -/
theorem not_independent_of_remember (h : ∀ i, ∀ᶠ n in atTop, R i n) : ¬Independent R := by
  rintro ⟨T, hi, ht⟩
  obtain ⟨i, hit⟩ := hi.nonempty
  have hf : ∃ᶠ n in atTop, n ∈ T := Nat.frequently_atTop_iff_infinite.mpr hi
  obtain ⟨j, hj, hlt, he⟩ := (hf.and_eventually ((eventually_gt_atTop i).and (h i))).exists
  exact ht _ hit _ hj hlt he

/-- A growing initial segment gives full memory. An equally long
window at the recent end may give only Markov strength. -/
theorem windows {g : ℕ → ℕ} (hg : Tendsto g atTop atTop)
    (he : Tendsto (fun n ↦ n - g n) atTop atTop) (x : X) :
    (Sequence (fun i n ↦ i < g n) x ↔ History x) ∧
    (Sequence (fun i n ↦ n - g n ≤ i) x ↔ Markov x) := by
  have h₁ := not_independent_of_remember (R := fun i n ↦ i < g n)
    fun i ↦ hg.eventually (eventually_gt_atTop i)
  have h₂ := independent_of_forget (R := fun i n ↦ n - g n ≤ i)
    fun i ↦ (he.eventually (eventually_gt_atTop i)).mono fun _ hi ↦ hi.not_ge
  exact ⟨(full h₁ x).out 1 6, (markov h₂ x).1.out 1 4⟩

end TopologyByExample.Alpha.Memory
