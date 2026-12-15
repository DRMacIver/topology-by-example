/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Subspaces
public import TopologyByExample.Theorems.CountableSpread

/-!
# Countable spread as a cardinal bound

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- The floored spread is countable iff every discrete subspace is countable. -/
theorem spread_eq_aleph0_iff {X : Type*} [TopologicalSpace X] :
    spread X = ℵ₀ ↔ CountableSpread X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_spread X), spread_le_iff le_rfl]
  simp_rw [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

end TopologyByExample.Cardinals
