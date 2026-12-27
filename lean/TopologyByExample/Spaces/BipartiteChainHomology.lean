/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BipartiteChainLoops
public import TopologyByExample.Theorems.SubmaximalFree
import Mathlib.Tactic.TypeStar

/-!
# First homology in a chain of bipartite orders

Submaximality makes the fundamental group free, so infinite generation
survives abelianization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BipartiteChain

/-- There are infinitely many maximal points. -/
theorem not_finite : ¬ Finite Space := not_finite_iff_infinite.mpr inferInstance

/-- An abelian fundamental group of a submaximal space must be cyclic. -/
theorem not_abelian : ¬ AbelianFundamentalGroupSpace Space :=
  fun _ ↦ not_finitelyGenerated submaximal.fg_pi1_of_abelian

/-- The first homology group is not finitely generated. -/
theorem not_fg_first : ¬ Module.Finite ℤ (SingularHomology ℤ Space 1) :=
  fun _ ↦ not_finitelyGenerated
    ⟨fg_pi1_of_free_of_fg_homology submaximal.free_fundamentalGroup⟩

/-- In particular the first homology group is nontrivial. -/
theorem not_trivialFirst : ¬ TrivialFirstHomologySpace Space := by
  intro h
  have := h.out
  exact not_fg_first inferInstance

/-- Infinite generation in degree one precludes finite generation of total homology. -/
theorem not_finitelyGeneratedHomology : ¬ FinitelyGeneratedHomologySpace Space :=
  fun h ↦ not_fg_first (h.fg 1)

end TopologyByExample.BipartiteChain
