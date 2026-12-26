/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Spaces.OrbitPairs
import Mathlib.Tactic.TypeStar

/-!
# A submaximal space with infinitely many orbits

In a disjoint sum of stars, a dense set contains all points away from the
centres, and so contains each whole star whose centre it contains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.OrbitArray

/-- Noncentral slots are isolated. -/
private theorem isolated {x : Point true} (h : x.slot ≠ 0) : IsOpen {x} := by
  rintro _ rfl he
  exact (h (he.resolve_left (by decide))).elim

/-- The disjoint sum of finite stars is submaximal. -/
theorem submaximal : SubmaximalSpace (Point true) := by
  intro A ha
  rintro ⟨m, i⟩ hx hc ⟨n, j⟩ he
  change n = m at he
  subst n
  have hi : i = 0 := hc.resolve_left (by decide)
  by_cases hj : j = 0
  · rwa [hj, ← hi]
  exact ha.mem_of_isOpen_singleton (isolated hj)

end TopologyByExample.OrbitArray
