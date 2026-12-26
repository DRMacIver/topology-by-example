/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Spaces.CofiniteCrossGame
public import TopologyByExample.Spaces.CrossSymmetric

/-!
# A symmetrizable strategic k-Rothberger space without a compact testing sequence

Use the cross topology of the cofinite reals and the cofinite natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CofiniteCross

open FrontierMined TopologyByExample.CofiniteCross

/-- TBE-OP-11308. The symmetric bases and the covering strategy work on the same grid. -/
theorem triple206 : RankedTriple0206 :=
  ⟨Grid ℝ ℕ, inferInstance, strategic.selection.finite, not_kOmega, symmetrizable⟩

/-- TBE-OP-11385. The second player can keep track of a countable set of missed columns. -/
theorem triple570 : RankedTriple0570 := by
  have := symmetrizable (A := ℝ) (B := ℕ)
  exact ⟨Grid ℝ ℕ, inferInstance, not_kOmega, strategic, RadialMore.weak_symm⟩

end TopologyByExample.OpenProblems.Resolved.CofiniteCross
