/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Separation
import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Sequential discreteness on the Kolmogorov quotient

A section lifts injective convergent sequences to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.SequentialDiscretenessQuotient

open FrontierMined KolmogorovQuotient

/-- Passing to a T₁ quotient identifies the two existence questions. -/
public theorem op10259 : Curated100Frontier10259 ↔ Curated100Frontier9191 := by
  constructor
  · rintro ⟨X, t, hp, hn, hz⟩
    have : PerfectlyNormalSpace (SeparationQuotient X) :=
      KolmogorovQuotient.perfectlyNormalSpace_iff.mpr hp
    refine ⟨SeparationQuotient X, inferInstance, this,
      CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete ?_,
      fun h ↦ hz (zeroDimensionalSpace_iff.mp h)⟩
    intro h
    obtain ⟨f, x, hi, hf⟩ := h.out
    exact hn ⟨mkSection ∘ f, mkSection x, isEmbedding_mkSection.injective.comp hi,
      (isEmbedding_mkSection.continuous.tendsto x).comp hf⟩
  rintro ⟨X, t, hp, hd, hz⟩
  exact ⟨X, t, hp, CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, hz⟩

end TopologyByExample.OpenProblems.Resolved.SequentialDiscretenessQuotient
