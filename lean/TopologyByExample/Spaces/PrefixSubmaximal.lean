/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountablePrefixTests
public import TopologyByExample.Theorems.DenseSets

/-!
# Submaximality of the space of countable tests at binary prefixes

Each foot has a neighbourhood whose other points are isolated tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.PrefixTests

/-- Every dense set contains every test and is open. -/
theorem submaximal : SubmaximalSpace Space := by
  intro A ha
  refine isOpen_iff.mpr fun x hx ↦ ⟨0, ?_⟩
  rintro (y | ⟨n, s⟩) hy
  · exact (show y = x from hy).symm ▸ hx
  exact ha.mem_of_isOpen_singleton (test_open n s)

end TopologyByExample.PrefixTests
