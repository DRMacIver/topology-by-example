/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.PairLoops

/-!
# Homotopy obstructions from a clopen base

Apply triviality of the homotopy groups without imposing any separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.ClopenHomotopy

open FrontierMined LocalHomotopy

/-- No fundamental group of a zero-dimensional space can be nonabelian. -/
theorem op10905 : ¬Curated100Frontier10905 := by
  rintro ⟨X, _, _, hn⟩
  exact hn abelian_of_zeroDimensional

/-- Every zero-dimensional space is aspherical. -/
theorem op10908 : ¬Curated100Frontier10908 := by
  rintro ⟨X, _, _, hn⟩
  exact hn aspherical_of_zeroDimensional

/-- No fundamental group of a zero-dimensional space can have nontrivial torsion. -/
theorem op10909 : ¬Curated100Frontier10909 := by
  rintro ⟨X, _, _, hn⟩
  exact hn torsionFree_of_zeroDimensional

end TopologyByExample.OpenProblems.Solutions.ClopenHomotopy
