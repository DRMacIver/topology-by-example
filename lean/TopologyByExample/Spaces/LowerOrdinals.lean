/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalModels
public import TopologyByExample.Spaces.LeafBundle019
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# The supercontinuum ordinal as a lower-set model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LowerOrdinal

noncomputable section

open Cardinal

/-- Identify the upper-set topology on the order dual with the initial ordinal model. -/
def model : Space ≃ₜ LowerOrdinal (Order.succ continuum.{0}).ord where
  toEquiv := Equiv.refl _
  continuous_toFun := by
    refine continuous_def.mpr fun U hU ↦ ?_
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ h hx ↦
      Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hU h hx
  continuous_invFun := by
    refine continuous_def.mpr fun U hU ↦ ?_
    exact Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr fun _ _ h hx ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU h hx

theorem hereditary : HereditarilyConnectedSpace Space :=
  (Homeomorph.hereditarilyConnectedSpace_iff model).mpr inferInstance

theorem toronto : TorontoSpace Space :=
  (TorontoSpace.invariant model).mpr
    (initial (aleph0_le_continuum.trans (Order.le_succ _))).2.1

theorem not_lindelof : ¬LindelofSpace Space := by
  intro h
  have hm : LindelofSpace (LowerOrdinal (Order.succ continuum.{0}).ord) :=
    isLindelof_univ_iff.mp (by
      simpa only [image_univ, model.surjective.range_eq] using
        (isLindelof_univ_iff.mpr h).image model.continuous)
  have hcof := (lindelof_iff _).mp hm
  rw [(isRegular_succ aleph0_le_continuum).cof_ord] at hcof
  exact (Order.lt_succ continuum).not_ge (hcof.trans aleph0_le_continuum)

end

end TopologyByExample.LowerOrdinal
