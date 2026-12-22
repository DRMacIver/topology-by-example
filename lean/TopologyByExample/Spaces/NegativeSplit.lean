/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NegativeSplit.Alpha
public import TopologyByExample.Spaces.NegativeSplit.Spectral
public import TopologyByExample.Spaces.NegativeSplit.Tight

/-!
# The splitting compactum with only negative coordinate tests on the remainder

The resulting spectral space is compactly generated and countably tight.
The isolated points are dense and radially closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.NegativeSplit

instance : Nonempty Space := ⟨nat 0⟩

/-- Every natural point is isolated. -/
theorem isolated : HasIsolatedPoint Space := ⟨nat 0, open_nat 0⟩

/-- Natural singletons still form a countable π-base. -/
theorem piWeight : CountablePiWeight Space := by
  apply CountablePiWeight.of_isolated (countable_range nat)
  intro U hu hn
  obtain ⟨n, h⟩ := dense.exists_mem_open hu hn
  exact ⟨nat n, mem_range_self n, h, open_nat n⟩

/-- The topology changed on the same set of points. -/
theorem size : #Space ≤ 2 ^ continuum :=
  (mk_le_of_injective (show Function.Injective Space.val from
    fun _ _ h ↦ congrArg Space.mk h)).trans SplitCompactum.cardinal

end TopologyByExample.NegativeSplit
