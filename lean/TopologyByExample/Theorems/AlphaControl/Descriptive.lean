/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Series
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# Equivalent definability of convergence for sets and sequences

Taking the range of a sequence of indices is Borel. In the reverse
direction we have a continuous reduction whenever one sequence converges.
Thus analytic, coanalytic and Borel convergence are each independent of
which of the two kinds of code we use.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

namespace Control

/-- A Borel change of parameters preserves analyticity. -/
theorem analytic_preimage {A B : Type*} [TopologicalSpace A] [MeasurableSpace A]
    [PolishSpace A] [BorelSpace A] [TopologicalSpace B] [MeasurableSpace B]
    [BorelSpace B] [MeasurableEq B] {S : Set B} (hs : AnalyticSet S)
    {f : A → B} (hf : Measurable f) : AnalyticSet (f ⁻¹' S) := by
  obtain ⟨P, t, hp, g, hg, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hs
  let := borel P
  let : BorelSpace P := ⟨rfl⟩
  have hm : MeasurableSet {z : A × P | f z.1 = g z.2} :=
    measurableSet_eq_fun (hf.comp measurable_fst) (hg.measurable.comp measurable_snd)
  convert hm.analyticSet.image_of_continuous continuous_fst using 1
  ext a
  simp [eq_comm]

open scoped Classical in
/-- Binary code for the range of a sequence of indices. -/
noncomputable def rangeBits (u : ℕ → ℕ) (i : ℕ) : Bool := decide (i ∈ range u)

/-- Reading the range is a Borel operation. -/
theorem measurable_rangeBits : Measurable rangeBits := by
  classical
  refine Measurable.of_eval fun i ↦ measurable_to_bool ?_
  have he : (fun u ↦ rangeBits u i) ⁻¹' {true} = ⋃ n, {u : ℕ → ℕ | u n = i} := by
    ext u
    simp [rangeBits, mem_range]
  rw [he]
  refine MeasurableSet.iUnion fun n ↦ ?_
  exact measurableSet_eq_fun (measurable_pi_apply n) measurable_const

end Control

open Control

variable {X : Type*} [TopologicalSpace X] (x : X) (f : ℕ → X)

/-- Positive convergence of the range is a Borel preimage of the set code. -/
theorem rangeBits_preimage :
    {u : ℕ → ℕ | Converges x (range (f ∘ u))} =
      rangeBits ⁻¹' codes (convergingFamily x f) := by
  ext u
  change Converges x (range (f ∘ u)) ↔ Converges x (f '' decode (rangeBits u))
  have he : decode (rangeBits u) = range u := by
    ext i
    simp [decode, rangeBits]
  rw [he, range_comp]

/-- Convergence of sequences of indices is analytic exactly when positive
convergence of sets of indices is analytic. -/
theorem analytic_sequences_iff :
    AnalyticSet (convergentSequences x f) ↔ AnalyticSet (codes (convergingFamily x f)) := by
  have : PolishSpace (ℕ → Bool) := {}
  refine ⟨fun hs ↦ ?_, analytic_sequences_of_analytic_convergence⟩
  by_cases h : (convergentSequences x f).Nonempty
  · obtain ⟨g, hg, he⟩ := reduction_to_sequences h
    rw [he]
    exact hs.preimage hg
  rw [finite_images_of_empty_sequences h]
  exact AnalyticSet.iUnion fun k ↦ (boundedTest_closed _ _ k).analyticSet

/-- Coanalytic convergence likewise means the same for the two kinds
of code. -/
theorem analytic_compl_sequences_iff :
    AnalyticSet (convergentSequences x f)ᶜ ↔
      AnalyticSet (codes (convergingFamily x f))ᶜ := by
  have : PolishSpace (ℕ → Bool) := {}
  constructor
  · intro hs
    by_cases h : (convergentSequences x f).Nonempty
    · obtain ⟨g, hg, he⟩ := reduction_to_sequences h
      rw [he, ← preimage_compl]
      exact hs.preimage hg
    rw [finite_images_of_empty_sequences h]
    exact (MeasurableSet.iUnion fun k ↦ (boundedTest_closed _ _ k).measurableSet).compl.analyticSet
  intro ha
  apply analytic_compl_sequences_of_range
  change AnalyticSet {u : ℕ → ℕ | Converges x (range (f ∘ u))}ᶜ
  rw [rangeBits_preimage, ← preimage_compl]
  exact analytic_preimage ha measurable_rangeBits

/-- Borel convergence is independent of the chosen kind of code. -/
theorem measurableSet_sequences_iff :
    MeasurableSet (convergentSequences x f) ↔ MeasurableSet (codes (convergingFamily x f)) := by
  constructor
  · intro hs
    by_cases h : (convergentSequences x f).Nonempty
    · obtain ⟨g, hg, he⟩ := reduction_to_sequences h
      rw [he]
      exact hs.preimage hg.measurable
    rw [finite_images_of_empty_sequences h]
    exact MeasurableSet.iUnion fun k ↦ (boundedTest_closed _ _ k).measurableSet
  intro ha
  rw [convergentSequences_eq, rangeBits_preimage]
  exact (ha.preimage measurable_rangeBits).inter (measurableSet_finiteVisits x f)

end TopologyByExample.Alpha
