/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MaximalIdealSubmaximal
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Analysis.Real.Cardinality

/-!
# The real line refined by a maximal codense ideal

The ideal contains the complement of a countable set. The refinement
is separable and retains the cuts of the ordinary real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.SeparableIdealLine

/-- A separable refinement of the real line by a maximal codense ideal. -/
abbrev Space := SeparableRefinement ℝ

/-- The countable set with complement in the ideal stays dense in the refinement. -/
theorem separable : SeparableSpace Space := SeparableRefinement.separableSpace ℝ

/-- The complement of that countable set is closed, discrete and uncountable. -/
theorem not_lindelof : ¬ LindelofSpace Space := SeparableRefinement.not_lindelofSpace

/-- The original real topology is metrizable. -/
theorem submetrizable : SubmetrizableSpace Space := LocalRefinement.submetrizable

/-- Every dense subset is open. -/
theorem submaximal : SubmaximalSpace Space := SeparableRefinement.submaximal ℝ

/-- The refinement stays connected and each point still separates the rays it defines. -/
theorem cutPointSpace : CutPointSpace Space := by
  have : PreconnectedSpace Space := (SeparableRefinement.isLocal ℝ).preconnectedSpace
  exact cutPointSpace_of_continuous_equiv_real LocalRefinement.toBase
    LocalRefinement.continuous_toBase

end TopologyByExample.SeparableIdealLine
