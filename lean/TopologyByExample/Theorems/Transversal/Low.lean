/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Classification
public import TopologyByExample.Theorems.AlphaFanProfile
public import TopologyByExample.Theorems.AlphaTestBase
import all TopologyByExample.Theorems.AlphaInjection
import TopologyByExample.Theorems.AlphaReflection

/-!
# A countable base at a point of a Fréchet–Urysohn space with Fσ topology

Analyticity of either positive convergence relation at that point suffices.
For converging sets the stronger Fσ condition detects the existence of a
neighbourhood converging to the point. Enumerations may have repetitions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

open MeasureTheory TallIdeal Control

variable {X : Type*} [TopologicalSpace X] [FrechetUrysohnSpace X]
    {f : ℕ → X} {x : X}

/-- On a countable Fréchet–Urysohn space with Fσ open codes, a countable
local base is equivalent to analytic codes for sets converging to the point. -/
theorem analytic_iff_first (hf : Surjective f) (ho : IsSigmaCompact (openCodes f)) :
    AnalyticSet (codes (convergingFamily x f)) ↔ (𝓝 x).IsCountablyGenerated := by
  have : Countable X := hf.countable
  constructor
  · intro ha
    have h := three_four (fanMarkov_profile (fanMarkov_of_sigmaCompact_opens hf ho)).2.1
    have hs : Selects .four x := h.out x
    have ht := (hs.on _).countablyTested_of_four_analytic_convergence ha
    rw [hf.range_eq] at ht
    exact countable_first_iff_countablyTested.mpr ht
  intro h
  have ht : CountablyTested x (range f) := hf.range_eq.symm ▸ countablyTested_of_first h
  have : PolishSpace (ℕ → Bool) := {}
  exact (FSigmaDelta.of_closed ht.convergingFamily_closed_representation).analytic

/-- The same condition in terms of convergent sequences. -/
theorem sequences_iff_first (hf : Surjective f) (ho : IsSigmaCompact (openCodes f)) :
    AnalyticSet (convergentSequences x f) ↔ (𝓝 x).IsCountablyGenerated :=
  (analytic_sequences_iff x f).trans (analytic_iff_first hf ho)

/-- Two Fσ codes detect a converging neighbourhood, locally at the
chosen point for the positive code. -/
theorem fSigma_iff_neighbourhood (hf : Surjective f)
    (ho : IsSigmaCompact (openCodes f)) :
    FSigma (codes (convergingFamily x f)) ↔ ∃ U ∈ 𝓝 x, Converges x U := by
  have h := three_four (fanMarkov_profile (fanMarkov_of_sigmaCompact_opens hf ho)).2.1
  have hs : Selects .four x := h.out x
  simpa only [hf.range_eq, univ_inter] using (hs.on (range f)).fSigma_iff_neighbourhood

end TopologyByExample.Alpha.Transversal
