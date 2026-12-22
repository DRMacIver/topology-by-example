/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpBoolLocalDiagonal
public import TopologyByExample.Theorems.CpBoolFusion

/-!
# Sequential Boolean function spaces on zero-dimensional domains

A countable intersection of clopens which fails to be open allows us
to obtain local diagonal choices and to combine them into a global
diagonal for each array of clopen disagreement sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.PointwiseFunctionSpace

variable {X : Type*} [TopologicalSpace X]

/-- On a zero-dimensional domain, every sequential Boolean pointwise function
space is Fréchet–Urysohn. -/
theorem frechet_of_sequential_bool [ZeroDimensionalSpace X]
    [SequentialSpace (PointwiseFunctionSpace X Bool)] :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Bool) := by
  rcases frechet_or_exists_clopen (X := X) with h | ⟨U, hu, hm, hn⟩
  · exact h
  refine frechet_of_clopen_choices fun W hw he ↦ ?_
  exact clopen_diagonal hu hm hn W (local_clopen_diagonal hu hm hn W hw he)

end TopologyByExample.PointwiseFunctionSpace
