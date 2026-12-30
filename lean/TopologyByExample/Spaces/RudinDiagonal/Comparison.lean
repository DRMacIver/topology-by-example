/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Piecewise
public import TopologyByExample.Spaces.RudinDiagonal.Diagonal
public import TopologyByExample.Theorems.GDeltaProperties

/-!
# The two atlases give nonhomeomorphic surfaces

The translated atlas has a Gδ diagonal, while the piecewise linear
atlas does not even have a small diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

/-- No homeomorphism identifies the two versions of the construction. -/
theorem not_homeomorphic : ¬ Nonempty (Surface ≃ₜ RudinManifold.Space) := by
  rintro ⟨e⟩
  exact Original.not_gdelta ((Homeomorph.gdeltaDiagonal_iff e).mp gdelta)

end TopologyByExample.RudinDiagonal
