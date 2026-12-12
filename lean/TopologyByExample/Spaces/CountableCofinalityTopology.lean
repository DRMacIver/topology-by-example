/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableCofinalityOrdinals
public import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Topology.Order.SuccPred

/-!
# Local bases in the space of countable-cofinality ordinals

At each point, countably many lower bounds suffice to define the neighbourhood filter.
Open initial segments isolate the least element of any nonempty subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Ordinal Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

private theorem countablyGenerated_nhds (a : Ordinal.{0}) (ha : a.cof ≤ ℵ₀) :
    (𝓝 a).IsCountablyGenerated := by
  obtain ⟨s, hs, hm⟩ := Order.exists_cof_eq (Iio a)
  have : Countable s := by
    rw [← mk_le_aleph0_iff, hm, Ordinal.cof_Iio, ← lift_cof]
    simpa using Cardinal.lift_le.mpr ha
  have he : 𝓝 a = (⨅ c : s, 𝓟 (Ioi c.val.val)) ⊓ 𝓟 (Iic a) := by
    refine le_antisymm (le_inf (le_iInf fun c ↦ le_principal_iff.mpr
      (isOpen_Ioi.mem_nhds c.val.property))
      (le_principal_iff.mpr (SuccOrder.isOpen_Iic.mem_nhds (mem_Iic.mpr le_rfl)))) ?_
    rw [nhds_eq_order]
    refine le_inf (le_iInf₂ fun b hb ↦ ?_) (le_iInf₂ fun b hb ↦ ?_)
    · obtain ⟨c, hc, hbc⟩ := hs ⟨b, hb⟩
      exact inf_le_left.trans (iInf_le_of_le (⟨c, hc⟩ : s)
        (principal_mono.mpr (Ioi_subset_Ioi hbc)))
    · exact inf_le_right.trans (principal_mono.mpr (Iic_subset_Iio.mpr hb))
  rw [he]
  infer_instance

/-- The countable-cofinality ordinals up to ω₁ · ω are first countable. -/
theorem firstCountableTopology : FirstCountableTopology Space := by
  have : FirstCountableTopology Big := by
    constructor
    intro x
    have := countablyGenerated_nhds x.val (mem_carrierSet.mp x.property).2
    rw [nhds_subtype]
    infer_instance
  exact homeomorph.isInducing.firstCountableTopology

/-- The countable-cofinality ordinals up to ω₁ · ω form a scattered space. -/
theorem scatteredSpace : ScatteredSpace Space := by
  have : ScatteredSpace Ordinal.{0} := scatteredSpace_of_isOpen_Iic fun _ ↦ SuccOrder.isOpen_Iic
  exact ScatteredSpace.of_injective (Subtype.val_injective.comp homeomorph.injective)
    (continuous_subtypeVal.comp homeomorph.continuous)

end TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
