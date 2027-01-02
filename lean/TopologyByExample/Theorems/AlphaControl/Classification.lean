/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.SetRank
public import TopologyByExample.Theorems.AlphaControl.SequenceRank

/-!
# Definability and α₄

The two kinds of convergence code have the same definability properties.
Under α₄, analyticity of either puts both in the class Fσδ. Their exact
positions within this class can differ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

namespace Control

/-- The canonical complete sets for the two ranks. -/
theorem finite_codes_complete :
    FSigmaComplete finiteBits ∧ FSigmaDeltaComplete finiteRows :=
  ⟨finiteBits_complete, finiteRows_complete⟩

/-- Fσδ subsets of Polish spaces are analytic. -/
theorem FSigmaDelta.analytic {Y : Type*} [TopologicalSpace Y] [PolishSpace Y]
    {S : Set Y} (h : FSigmaDelta S) : AnalyticSet S := by
  obtain ⟨C, hc, rfl⟩ := h.closed_representation
  exact AnalyticSet.iInter fun i ↦ AnalyticSet.iUnion fun j ↦ (hc i j).analyticSet

end Control

open Control

variable {X : Type*} [TopologicalSpace X]

/-- Analytic, coanalytic and Borel convergence have the same meaning
for sets and for sequences, even with repeated entries or an omitted limit. -/
theorem convergence_definability (x : X) (f : ℕ → X) :
    (AnalyticSet (convergentSequences x f) ↔ AnalyticSet (codes (convergingFamily x f))) ∧
    (AnalyticSet (convergentSequences x f)ᶜ ↔ AnalyticSet (codes (convergingFamily x f))ᶜ) ∧
    (MeasurableSet (convergentSequences x f) ↔ MeasurableSet (codes (convergingFamily x f))) :=
  ⟨analytic_sequences_iff x f, analytic_compl_sequences_iff x f, measurableSet_sequences_iff x f⟩

/-- Once α₄ holds, either kind of analytic code gives the same sharp
upper bound for both kinds of code. -/
theorem SelectsOn.analytic_iff_low_codes {x : X} {f : ℕ → X}
    (h : SelectsOn .four x (range f)) :
    (AnalyticSet (codes (convergingFamily x f)) ∨ AnalyticSet (convergentSequences x f)) ↔
    (FSigmaDelta (codes (convergingFamily x f)) ∧ FSigmaDelta (convergentSequences x f)) := by
  refine ⟨fun ha ↦ ?_, fun hs ↦ .inr hs.2.analytic⟩
  have ht := h.countablyTested_of_four_analytic_convergence
    (ha.elim id (analytic_sequences_iff x f).mp)
  exact ⟨FSigmaDelta.of_closed ht.convergingFamily_closed_representation, ht.sequences_fSigmaDelta⟩

end TopologyByExample.Alpha
