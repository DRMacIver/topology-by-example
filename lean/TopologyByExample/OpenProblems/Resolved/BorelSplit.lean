/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticFilter
import TopologyByExample.Theorems.BaireSouslin

/-!
# Splitting sequences of Borel sets

If every finite subset of a standard Borel space is contained in infinitely many members of a
sequence of Borel sets, then the indices can be divided into two parts such that the same is true of
the members with index in each part. This follows from the classical theorem of Jalali-Naini and
Talagrand on filters with the Baire property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.AnalyticSplitting

/-- A sequence of Borel sets that contains every finite set infinitely often can be divided into two
parts with the same property. -/
theorem exists_split_of_borel {X : Type} [MeasurableSpace X] [StandardBorelSpace X]
    {U : ℕ → Set X} (hU : ∀ n, MeasurableSet (U n))
    (hfin : ∀ t : Finset X, {n | (↑t : Set X) ⊆ U n}.Infinite) :
    ∃ B : Set ℕ, ∀ t : Finset X, {n | n ∈ B ∧ (↑t : Set X) ⊆ U n}.Infinite ∧
      {n | n ∉ B ∧ (↑t : Set X) ⊆ U n}.Infinite := by
  classical
  let G (k : ℕ) : Set ((Fin k → X) × (ℕ → Bool)) :=
    {p | ∀ i, (∀ j, p.1 j ∈ U i) → p.2 i = true}
  have hG (k) : MeasurableSet (G k) := by
    have : G k = ⋂ i, (⋂ j, (fun p : (Fin k → X) × (ℕ → Bool) ↦ p.1 j) ⁻¹' U i)ᶜ ∪
        (fun p : (Fin k → X) × (ℕ → Bool) ↦ p.2 i) ⁻¹' {true} := by
      ext p
      simp only [G, mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff, mem_preimage,
        mem_singleton_iff, imp_iff_not_or]
    rw [this]
    refine MeasurableSet.iInter fun i ↦ .union (.compl (.iInter fun j ↦ ?_)) ?_
    · exact ((measurable_pi_apply j).comp measurable_fst) (hU i)
    · exact ((measurable_pi_apply i).comp measurable_snd) (measurableSet_singleton true)
  let F : Set (ℕ → Bool) := ⋃ k, Prod.snd '' G k
  have hF : AnalyticSet F := AnalyticSet.iUnion fun k ↦ (hG k).analyticSet_image measurable_snd
  have hmem {c : ℕ → Bool} : c ∈ F ↔ ∃ t : Finset X, ∀ i, (↑t : Set X) ⊆ U i → c i = true := by
    simp only [F, mem_iUnion]
    constructor
    · rintro ⟨k, ⟨x, c⟩, hx, rfl⟩
      exact ⟨Finset.univ.image x, fun i hi ↦ hx i fun j ↦ hi (by simp)⟩
    · rintro ⟨t, ht⟩
      refine ⟨t.card, ⟨fun j ↦ t.equivFin.symm j, c⟩, fun i hi ↦ ht i fun y hy ↦ ?_, rfl⟩
      simpa using hi (t.equivFin ⟨y, hy⟩)
  obtain ⟨s, hs, hB⟩ := exists_intervals (baireMeasurableSet_of_analytic hF)
    (fun a ha b hab ↦ by
      obtain ⟨t, ht⟩ := hmem.mp ha
      exact hmem.mpr ⟨t, fun i hi ↦ hab i (ht i hi)⟩)
    (fun a ha b hb ↦ by
      obtain ⟨t, ht⟩ := hmem.mp ha
      obtain ⟨t', ht'⟩ := hmem.mp hb
      refine (hfin (t ∪ t')).mono fun n hn ↦ ?_
      rw [mem_ofPred_eq, Finset.coe_union, union_subset_iff] at hn
      exact ⟨ht n hn.1, ht' n hn.2⟩)
  refine ⟨{i | ∃ k, s (2 * k) ≤ i ∧ i < s (2 * k + 1)}, fun t ↦
    split_of_intervals (A := {i | (↑t : Set X) ⊆ U i}) hs ?_⟩
  simpa using
    hB (fun n ↦ decide ((↑t : Set X) ⊆ U n)) (hmem.mpr ⟨t, fun i hi ↦ by simpa using hi⟩)

end TopologyByExample.OpenProblems.Resolved.AnalyticSplitting
