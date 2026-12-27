/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalLindelofCovers
public import TopologyByExample.Theorems.ParaLindelofComponents
import all TopologyByExample.Theorems.LeafBundle023
import Mathlib.Tactic.TypeStar

/-!
# Path components in locally Lindelöf para-Lindelöf spaces

Any star-countable open cover reduces to countably many members on
each path component. Countably many components therefore suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocallyLindelofSpace

variable {X : Type*} [TopologicalSpace X] [LocallyLindelofSpace X] [ParaLindelofSpace X]

/-- Countably many path components suffice for Lindelöfness. -/
theorem lindelof_of_pathComponents [Countable (ZerothHomotopy X)] : LindelofSpace X := by
  obtain ⟨V, hv, hb⟩ := exists_starCountable (X := X)
  obtain ⟨T, ht, he⟩ := hv.countable_of_pathComponents
  choose S hs hL using hb
  have hu : ⋃ v ∈ T, S v = univ :=
    univ_subset_iff.mp (he.ge.trans (iUnion₂_mono fun v _ ↦ hs v))
  exact isLindelof_univ_iff.mp (hu ▸ ht.isLindelof_biUnion fun v _ ↦ hL v)

/-- Finite generation of total homology bounds the number of path components. -/
theorem lindelof_of_fg [FinitelyGeneratedHomologySpace X] : LindelofSpace X := by
  have : Finite (ZerothHomotopy X) := SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology
  exact lindelof_of_pathComponents

/-- The Euler characteristic hypothesis includes finite-dimensional rational H₀. -/
theorem lindelof_of_euler [h : EulerCharacteristicZeroSpace X] : LindelofSpace X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  have : Finite (ZerothHomotopy X) := FiniteComponentRange.finite_of_finiteH0 ℚ (hf 0)
  exact lindelof_of_pathComponents

end TopologyByExample.LocallyLindelofSpace
