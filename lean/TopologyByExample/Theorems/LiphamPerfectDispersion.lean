/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SecondCountableDispersion
import TopologyByExample.Cardinals.Inequalities

/-!
# Countable dispersion in perfectly normal Lindelöf spaces

Perfect normality gives hereditary Lindelöfness here. Separability or first countability
with the Hausdorff axiom supplies the weight bound for the dispersion theorem under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample

open Cardinals

variable {X : Type*} [TopologicalSpace X] [BiconnectedSpace X]
  [PerfectlyNormalSpace X] [LindelofSpace X]

private theorem dispersion [WeightAtMostContinuum X] (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet X := by
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact hasCountableDispersionSet_of_hereditarilyLindelof_biconnected_ch hCH

/-- Under CH, a separable perfectly normal Lindelöf biconnected space has a countable
dispersion set. -/
theorem hasCountableDispersionSet_of_separable_perfectlyNormal_lindelof_biconnected_ch
    [SeparableSpace X] (hCH : continuum.{0} = aleph 1) : HasCountableDispersionSet X := by
  have : WeightAtMostContinuum X := CompactHausdorff.separable_regular_weightAtMostContinuum
  exact dispersion hCH

/-- Under CH, a first-countable perfectly normal Lindelöf biconnected T₁ space has a
countable dispersion set. -/
theorem hasCountableDispersionSet_of_firstCountable_perfectlyNormal_lindelof_biconnected_ch
    [T1Space X] [FirstCountableTopology X] (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet X := by
  have hχ : character X ≤ ℵ₀ := (character_eq_aleph0_iff.mpr inferInstance).le
  have hc := card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0
    hχ (lindelofDegree_eq_aleph0_iff.mpr inferInstance).le
  have : WeightAtMostContinuum X := weight_le_continuum_iff.mp
    ((weight_le_max_card_character X).trans (max_le hc (hχ.trans aleph0_le_continuum)))
  exact dispersion hCH

end TopologyByExample
