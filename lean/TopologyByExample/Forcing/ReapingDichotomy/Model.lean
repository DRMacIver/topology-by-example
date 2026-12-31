/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReapingDichotomy.Dichotomy
public import TopologyByExample.Forcing.ReapingDichotomy.Axiom
import TopologyByExample.Forcing.ReapingDichotomy.Generic
import TopologyByExample.Forcing.ReapingDichotomy.Filter
import TopologyByExample.Forcing.PPoint.Proper

/-!
# The P-ideal dichotomy from proper forcing preserving a P-point

The P-ideal forcing is totally proper and therefore preserves the base.
Apply the forcing axiom to the chain of initial images in the generic set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ThinSets

variable {M : CTM.{u}} {W : ZFSet.{u}}

/-- A totally proper poset introduces no subsets of ω, so the axiom
supplies filters on it. -/
theorem ProperPPointAxiomIn.hasFiltersIn_of_totallyProper {P : ForcingPoset M.carrier}
    (h : ProperPPointAxiomIn W M.carrier) (hp : RowHitting.TotallyProper M.carrier P) :
    HasFiltersIn M.carrier P := by
  refine h.hasFiltersIn P hp.isProperIn fun G hG ↦ h.2.1.extend hp.isProperIn hG ?_
  intro A hA hs
  have hc := isCountableIn_of_subset hA omega_mem hs isCountableIn_omega
  have hv := hp.hasMasters.noNew G hG _ omega_mem A hA hs hc
  exact h.2.1.generates A hv hs

/-- The forcing axiom preserving one P-point implies the P-ideal
dichotomy on every set. -/
theorem ProperPPointAxiomIn.dichotomy (h : ProperPPointAxiomIn W M.carrier) :
    PIdealDichotomyIn M.carrier := by
  intro X _ I hi S
  by_cases ho : CountablyCovered M.carrier X I
  · exact .inr ho
  left
  obtain ⟨f, hf, hchain⟩ :=
      (h.hasFiltersIn_of_totallyProper S.totallyProper).exists_inclusionChain hi fun G hG ↦ by
    obtain ⟨B, hB, -, hu, hb⟩ := S.generic_homogeneous ho hG
    rw [← proper_preserves_aleph1 M S.poset S.totallyProper.isProperIn hG]
    exact exists_chain_of_homogeneous (subset_genericExtension _ hG.one_mem hi) hB hu hb
  exact hchain.homogeneous S hf

end TopologyByExample.Forcing
