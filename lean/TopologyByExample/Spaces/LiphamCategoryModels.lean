/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiphamPolishCone
public import TopologyByExample.Spaces.LiphamRationalSheets
public import TopologyByExample.Theorems.LiphamCategoryCones

/-!
# Separable metric Lipham spaces under coanalytic induction

The marked Polish example and its rational sheets supply the two models for
the cone construction. A power of the Rubin–Schori–Walsh–Pol space as fibre
gives a nonhomogeneous Polish example.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable (h : VidnyanszkyCoanalyticInduction)

namespace LiphamCategoryCones

open PolishBiconnectedVL

/-- The marked Polish model for Baire cones. -/
def polishModel : Model true where
  M := PolishBiconnectedVL.Space h
  core := setDX (spaceData h)
  count := LiphamRationalSheets.marks_countable h
  meet := LiphamRationalSheets.marks_coreIntersection h
  survives := fun _ hE ↦ (isConnected_compl_finite (spaceData h) hE).isPreconnected
  category := iff_of_true inferInstance rfl

/-- The model with a nonempty open meagre subspace. -/
def sheetModel : Model false where
  M := LiphamRationalSheets.Space h
  core := LiphamRationalSheets.core h
  count := LiphamRationalSheets.core_countable h
  meet := LiphamRationalSheets.coreIntersection h
  survives := fun _ hE ↦ LiphamRationalSheets.isPreconnected_compl_finite h hE
  category := iff_of_false (LiphamRationalSheets.not_baireSpace h) Bool.false_ne_true

/-- Both choices of category are available under coanalytic induction. -/
theorem models (h : VidnyanszkyCoanalyticInduction) (b : Bool) : Nonempty (Model b) := by
  cases b
  · exact ⟨sheetModel h⟩
  · exact ⟨polishModel h⟩

end LiphamCategoryCones

namespace LiphamRationalSheets

/-- There is no dispersion point since deleting any single point leaves
a connected set with more than one point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (Space h) := by
  intro hp
  obtain ⟨p, ht⟩ := hp.exists_point
  have hs := ht _ Subset.rfl (isPreconnected_compl_finite h (finite_singleton p))
  obtain ⟨x, hx⟩ := exists_notMem_of_countable
    (hs.countable.union (countable_singleton p))
  exact hx (or_iff_not_imp_right.mpr fun hn ↦ hn)

/-- The common marks form a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (Space h) :=
  hasCountableDispersionSet_of_coreIntersection (core_countable h) (coreIntersection h)

end LiphamRationalSheets

namespace LiphamPolishCone

open LiphamCategoryCones PolishBiconnectedVL

local instance : Infinite RSWSpace := rswSpace_infinite
local instance : IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
local instance : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected

/-- A cone blow-up of the marked example at a point outside the marks. -/
abbrev Example := Blow (spaceData h) (polishModel h).point

/-- The general transfer properties for this specific cone. -/
theorem profile : Properties Fibre true (Example h) :=
  properties_model Fibre (polishModel h)

/-- The countable power of the Rubin–Schori–Walsh–Pol space is completely
metrizable, hence so is the blow-up. -/
theorem complete : IsCompletelyMetrizableSpace (Example h) :=
  ConeBlowUp.isCompletelyMetrizableSpace

/-- The local dimension obstruction prevents transitivity. -/
theorem asymmetric : ¬HomogeneousSpace (Example h) :=
  not_homogeneous _ _ (exists_notMem_of_countable (polishModel h).count).choose_spec

end LiphamPolishCone

end TopologyByExample
