/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsProducts
public import TopologyByExample.Theorems.OmegaLindelofPowers
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.Separation

/-!
# Covering properties of the row space

Hereditary Lindelöfness gives the closed-set condition, and Lindelöfness
of finite powers suffices to thin ω-covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof CoverGames

/-- A prepared matrix has an ω-Lindelöf row space. -/
theorem Prepared.omega {m : Matrix} (h : Prepared m) :
    CountableSubcover .omega m.space := by
  apply countableSubcover_omega_iff_lindelof_fin.mpr
  intro n
  have := h.powers n
  infer_instance

/-- Every closed subset of the row space is a Gδ. -/
theorem gdelta (m : Matrix) : GDeltaSpace m.space := by
  have : HereditarilyLindelofSpace m.space := m.hereditary
  have : PerfectlyNormalSpace m.space :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  exact GDeltaSpace.of_perfectlyNormal

end TopologyByExample.PowerRows
