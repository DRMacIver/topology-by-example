/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Difference
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.InducedTightness
public import TopologyByExample.Theorems.ChartShrinking.Size
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.CompactHausdorffCore
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Hereditary separation and shrinking from a countable closure difference

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open Cardinal

namespace AlmostClosure

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [SecondCountableTopology Y] {e : X → Y}

/-- Corestricting to the image permits the same common-closure argument
even when there are many missing coordinate points. -/
theorem separation (h : AlmostClosure e) (hi : Function.Injective e) (he : Continuous e) :
    UltranormalSpace X ∧ CountablyParacompactSpace X := by
  have : ZeroDimensionalSpace (range e) := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  have hr : Continuous (rangeFactorization e) := he.subtype_mk _
  have hin := rangeFactorization_injective.mpr hi
  exact ⟨h.common.ultranormal hin hr, h.common.countably_paracompact hin hr⟩

theorem subspaces (h : AlmostClosure e) (hi : Function.Injective e) (he : Continuous e)
    (S : Set X) : UltranormalSpace S ∧ CountablyParacompactSpace S := by
  have : ZeroDimensionalSpace S := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  exact (h.restrict S).separation (hi.comp Subtype.val_injective) (he.comp continuous_subtypeVal)

theorem perfect [T1Space X]
    (h : AlmostClosure e) (hi : Function.Injective e) (he : Continuous e) :
    PerfectlyNormalSpace X := by
  have := (h.separation hi he).1
  exact { toNormalSpace := normal_of_ultranormal, closed_gdelta := fun _ ↦ h.closed he }

/-- The continuum-sized bound applies separately in every subspace. -/
theorem shrinking [T2Space X]
    (h : AlmostClosure e) (hi : Function.Injective e) (he : Continuous e)
    (ch : continuum.{0} = ℵ₁) (hc : #X ≤ 𝔠) (S : Set X) : ShrinkingSpace S := by
  obtain ⟨hu, hp⟩ := h.subspaces hi he S
  have := h.hereditary hi
  have : CountablyTightSpace X := CompactHausdorff.hereditarilySeparable_countablyTight
  have := CountablyTightSpace.subtype S
  exact ChartShrinking.continuum ch ⟨normal_of_ultranormal, inferInstance⟩
    ((h.restrict S).common.extent (rangeFactorization_injective.mpr
      (hi.comp Subtype.val_injective))) ((mk_subtype_le _).trans hc)

end AlmostClosure

end

end TopologyByExample.UltrafilterRows
