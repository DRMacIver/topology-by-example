/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Model
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.HL
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff

/-!
# The negative consistency direction for TBE-OP-4911

The model of the incidence principle uses a modification of the
iteration in Eisworth, Nyikos and Shelah, *Gently killing S-spaces*.
A compact ccc completely normal Hausdorff space is hereditarily
Lindelöf under this principle. Regularity then gives perfect normality.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.CccIncidence

open FrontierMined CompactHausdorff

/-- Under the incidence principle no ccc completely normal compact Hausdorff
space can fail to be perfectly normal. -/
public theorem op4911 :
    Forcing.IncidenceTable.Principle → ¬ CompactHausdorffFrontierCccT5NotPerfectlyNormal := by
  rintro h ⟨X, _, _, _, hccc, _, hn⟩
  have := hereditarilyLindelof_of_incidence h hccc
  exact hn perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

end TopologyByExample.OpenProblems.Resolved.CccIncidence
