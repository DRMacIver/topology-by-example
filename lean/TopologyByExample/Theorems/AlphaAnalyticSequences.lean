/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSequenceTests

/-!
# From analytic set families to sequences of indices

A positive presentation passes analyticity to the convergent sequences,
a negative one to the divergent sequences. In the negative result it
suffices to code any family of tests which detects convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- Analytic codes for converging sets give analytic sequence convergence. -/
theorem analytic_sequences_of_analytic_convergence
    (ha : AnalyticSet (codes (convergingFamily x f))) :
    AnalyticSet (convergentSequences x f) := by
  obtain ⟨P, t, hp, B, ho, hb, hc⟩ := Tests.positive_family ha
  exact analytic_sequences_of_positive (B := B) (fun z _ ↦ ho z) hb hc

/-- Analytic codes for a family of tests give coanalytic convergence. -/
theorem analytic_compl_sequences_of_tests {J : Set (Set ℕ)}
    (ht : TestedBy x (range f) (fun I : J ↦ f '' I.val))
    (ha : AnalyticSet (codes J)) : AnalyticSet (convergentSequences x f)ᶜ := by
  obtain ⟨P, t, hp, B, ho, hb⟩ := Tests.negative_family ht ha
  exact hb.analytic_compl_sequences fun z _ ↦ ho z

/-- In particular all the traces missing a neighbourhood can serve as tests. -/
theorem analytic_compl_sequences_of_analytic_avoidance
    (ha : AnalyticSet (codes (avoidingFamily x f))) :
    AnalyticSet (convergentSequences x f)ᶜ :=
  analytic_compl_sequences_of_tests (testedBy_avoidingFamily x f) ha

/-- The regularity alternative for sequences on one support. -/
theorem analytic_sequences_or_compl
    (ha : AnalyticSet (codes (convergingFamily x f)) ∨
      AnalyticSet (codes (avoidingFamily x f))) :
    AnalyticSet (convergentSequences x f) ∨ AnalyticSet (convergentSequences x f)ᶜ :=
  ha.imp analytic_sequences_of_analytic_convergence analytic_compl_sequences_of_analytic_avoidance

end TopologyByExample.Alpha
