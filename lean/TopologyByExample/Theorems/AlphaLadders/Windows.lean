/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLadders.Markov
public import TopologyByExample.Spaces.LadderSystemExamples

/-!
# Compact witnesses for the memory dichotomy

An uncountable discrete set of nodes distinguishes the range and
sequence payoffs. An uncountable sum of disjoint convergent sequences
distinguishes the two classes of schedules even for the weaker payoff.
The witnesses work simultaneously for all schedules.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.LadderSystems

open Alpha.Choice Alpha.Memory

variable {I : Type}

/-- No ladders, just isolated nodes. -/
def nodes (I : Type) : Data Empty I where
  s := Empty.elim
  inj i := i.elim
  apart {i} := i.elim

/-- Every schedule suffices for the range. For sequences one must
have no infinite independent set of times. -/
theorem nodes_game (hu : ¬Countable I) :
    let X := OnePoint (nodes I).Space
    CompactSpace X ∧ T2Space X ∧ WSpace X ∧
      RangeMarkov (∞ : X) ∧ ¬Markov (∞ : X) ∧
      ∀ R : ℕ → ℕ → Prop, Ranges R (∞ : X) ∧ (Sequence R (∞ : X) ↔ ¬Independent R) := by
  let A := nodes I
  have : T2Space A.Space := A.t2
  have : WSpace (OnePoint A.Space) := A.onePoint_w_iff.mpr ⟨fun _ ↦ 0, fun i ↦ i.elim⟩
  have := WSpace.frechet (X := OnePoint A.Space)
  have hr := A.rangeMarkov_of_countable
  have hn : ¬Markov (∞ : OnePoint A.Space) := fun h ↦ hu (A.markov_iff_countable.mp h).2
  refine ⟨inferInstance, inferInstance, inferInstance, hr, hn, fun R ↦
    ⟨(union_of_rangeMarkov R hr).ranges, fun h hi ↦ hn (h.markov hi), fun h ↦ ?_⟩⟩
  exact ((full h _).out 1 6).mpr (history_of_w _)

/-- A single compactum on which an infinite independent set
prevents success even for ranges. -/
theorem rows_game (hu : ¬Countable I) :
    let X := OnePoint (rows I).Space
    CompactSpace X ∧ T2Space X ∧ WSpace X ∧ ¬RangeMarkov (∞ : X) ∧
      ∀ R : ℕ → ℕ → Prop, (Ranges R (∞ : X) ↔ ¬Independent R) ∧
        (Sequence R (∞ : X) ↔ ¬Independent R) := by
  let A := rows I
  have : T2Space A.Space := A.t2
  have : WSpace (OnePoint A.Space) := A.onePoint_w_iff.mpr (rows_separated I)
  have := WSpace.frechet (X := OnePoint A.Space)
  have hn := mt A.rangeMarkov_iff_countable.mp hu
  refine ⟨inferInstance, inferInstance, inferInstance, hn, fun R ↦ ⟨⟨fun h hi ↦ hn (h.markov hi),
    fun h ↦ ?_⟩, fun h hi ↦ hn (h.markov hi).rangeMarkov, fun h ↦ ?_⟩⟩
  · exact ((full h _).out 4 6).mpr (history_of_w _)
  exact ((full h _).out 1 6).mpr (history_of_w _)

/-- Two schedules with the very same memory budget at each stage
can have different strengths for both objectives. -/
theorem rows_windows (hu : ¬Countable I) {g : ℕ → ℕ} (hg : Tendsto g atTop atTop)
    (he : Tendsto (fun n ↦ n - g n) atTop atTop) :
    let x := (∞ : OnePoint (rows I).Space)
    Sequence (fun i n ↦ i < g n) x ∧ Ranges (fun i n ↦ i < g n) x ∧
      ¬Sequence (fun i n ↦ n - g n ≤ i) x ∧ ¬Ranges (fun i n ↦ n - g n ≤ i) x := by
  have hh := (rows_game hu).2.2.2.2
  have h₁ := not_independent_of_remember (R := fun i n ↦ i < g n)
    fun i ↦ hg.eventually (eventually_gt_atTop i)
  have h₂ := independent_of_forget (R := fun i n ↦ n - g n ≤ i)
    fun i ↦ (he.eventually (eventually_gt_atTop i)).mono fun _ hi ↦ hi.not_ge
  exact ⟨(hh _).2.mpr h₁, (hh _).1.mpr h₁, fun h ↦ (hh _).2.mp h h₂, fun h ↦ (hh _).1.mp h h₂⟩

end TopologyByExample.LadderSystems
