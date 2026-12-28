/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.TinyBundle007
import Mathlib.Topology.Bases

/-!
# Cardinal bounds after adjoining an isolated point and a tail

First adjoin an isolated point to a second countable space, then
add a right-order tail. The original countable base and the least
neighbourhoods on the added points control weight and hereditary density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

variable {X : Type} [TopologicalSpace X]
    [SecondCountableTopology X]

/-- A countable base on the sum and the least neighbourhoods of the
tail points together give a base of size at most the first uncountable cardinal. -/
theorem weight_tail_plus_point_secondCountable :
    weight (RightOrderOmegaOneTail (X ⊕ Unit)) ≤ ℵ₁ :=
  weight_tail_secondCountable

/-- Every subspace still has a countable dense set after the two extensions. -/
theorem hereditaryDensity_tail_plus_point_secondCountable :
    hereditaryDensity (RightOrderOmegaOneTail (X ⊕ Unit)) ≤ ℵ₀ :=
  hereditaryDensity_tail_secondCountable

end TopologyByExample.Cardinals.Standard
