/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RadialLayers
public import Mathlib.Analysis.Real.Sqrt

/-!
# A subspace of a sigma product with at most one exceptional coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.TightSigma

/-- Two disjoint dense sets of cuts, avoiding the default value. -/
def cuts : Set ℝ :=
  (range (fun q : ℚ ↦ (q : ℝ)) ∪ range (fun q : ℚ ↦ Real.sqrt 2 + q)) \ {0}

/-- Only countably many nonzero coordinates, at most one at a cut. -/
abbrev Space :=
  {f : ℝ → ℝ // (Function.support f).Countable ∧ {i | f i ∈ cuts}.Subsingleton}

/-- The exceptional values are countable. -/
theorem countable_cuts : cuts.Countable :=
  ((countable_range _).union (countable_range _)).mono sdiff_subset

/-- Zero is available in every coordinate. -/
theorem zero_notMem_cuts : (0 : ℝ) ∉ cuts := fun h ↦ h.2 rfl

end TopologyByExample.TightSigma
