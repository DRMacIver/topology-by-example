/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.AlphaImplications
import TopologyByExample.Spaces.LeafBundle013
import TopologyByExample.Theorems.PairAlphaCopies

/-!
# The CH side of the universal α implications

The matrix counterexamples refute these implications under CH. A
positive solution for α₂ in a model also gives one for α₁.₅ there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.AlphaImplications

open Alpha Alpha.Matrix

/-- The first matrix has α₁.₅ but fails α₁. -/
theorem not_halfOne (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬halfOne :=
  fun e ↦ half_no h (e _ (half_yes h))

/-- The same matrix also has α₂. -/
theorem not_twoOne (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬twoOne :=
  fun e ↦ not_halfOne h fun X _ hx ↦ e X (half_two hx)

/-- The other implication with antecedent α₂ has the same truth value. -/
theorem twoOne_iff :
    twoOne ↔ ∀ (X : Type) [TopologicalSpace X], Space .two X → Space .half X :=
  two_one_iff_two_half

end TopologyByExample.OpenProblems.AlphaImplications
