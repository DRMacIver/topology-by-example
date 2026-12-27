/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionTightness
public import TopologyByExample.Spaces.PrueferFunctionSpread

/-!
# Six cardinal functions of the pointwise groups

The same upper bound works for all six functions. The lower bounds
use the crossing obstruction, the discrete family of peaks and the
approximation at the constant function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal Cardinals

variable (A : Set ℝ)

theorem spread_eq : spread (Space A) = max ℵ₀ #A := by
  apply le_antisymm
  · exact (spread_le_hereditaryDensity _).trans
      ((hereditaryDensity_le_networkWeight _).trans (network_upper A))
  refine max_le (aleph0_le_spread _) ?_
  exact (mk_image_eq_of_injOn _ _ (peak_injOn (A := A) Subset.rfl)).symm.trans_le
    (mk_le_spread (peak_discrete Subset.rfl))

theorem network_eq : networkWeight (Space A) = max ℵ₀ #A :=
  le_antisymm (network_upper A)
    ((density_eq A).symm.trans_le (density_le_networkWeight _))

theorem hereditary_density : hereditaryDensity (Space A) = max ℵ₀ #A :=
  le_antisymm ((hereditaryDensity_le_networkWeight _).trans (network_upper A))
    ((spread_eq A).symm.trans_le (spread_le_hereditaryDensity _))

theorem hereditary_lindelof : hereditaryLindelof (Space A) = max ℵ₀ #A :=
  le_antisymm ((hereditaryLindelof_le_networkWeight _).trans (network_upper A))
    ((spread_eq A).symm.trans_le (spread_le_hereditaryLindelof _))

theorem six_invariants :
    density (Space A) = max ℵ₀ #A ∧ networkWeight (Space A) = max ℵ₀ #A ∧
    tightness (Space A) = max ℵ₀ #A ∧ spread (Space A) = max ℵ₀ #A ∧
    hereditaryDensity (Space A) = max ℵ₀ #A ∧ hereditaryLindelof (Space A) = max ℵ₀ #A :=
  ⟨density_eq A, network_eq A, tightness_eq A, spread_eq A,
    hereditary_density A, hereditary_lindelof A⟩

end TopologyByExample.PrueferFunction
