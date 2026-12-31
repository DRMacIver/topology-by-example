/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFanContraction
public import TopologyByExample.Theorems.OstaszewskiFanFixedPoint
public import TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
import all TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
public import TopologyByExample.Theorems.OstaszewskiFanDimension
import TopologyByExample.Theorems.Disconnectedness

/-!
# Applications to the Kunen-line and Q-set cones

The two cones are half-open cylinders with a single point added,
so the contraction, dimension and fixed-point theorems apply.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open KunenUnitInterval

variable {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
variable {hMA : SetTheory.MartinsAxiomSigmaCentredFull}
variable {hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1}

private theorem kunen_zero : ZeroDimensionalSpace (Base hCH) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  constructor
  intro U
  constructor
  · intro hu
    obtain ⟨k, -, hk⟩ := (nhds_hasBasis_nhdBase hCH x).mem_iff.mp hu
    exact ⟨nhdBase hCH x k, ⟨isClopen_nhdBase _ _ _, mem_nhdBase_self _ _ _⟩, hk⟩
  · rintro ⟨W, ⟨hw, hx⟩, hs⟩
    exact mem_of_superset (hw.isOpen.mem_nhds hx) hs

theorem kunen_dimension : DimAtMostOneSpace (ConeKunenLine.Space hCH) := by
  have : ZeroDimensionalSpace (Base hCH) := kunen_zero
  exact (Homeomorph.dimAtMostOneSpace_iff
    (ConeKunenLine.homeoOnePoint (hCH := hCH))).mpr dimension

theorem kunen_contractible : ContractibleSpace (ConeKunenLine.Space hCH) := by
  have : ContractibleSpace (Fan (KunenUnitInterval.Base hCH)) := contractible
  exact (ConeKunenLine.homeoOnePoint (hCH := hCH)).contractibleSpace

theorem kunen_fixed : FixedPointProperty (ConeKunenLine.Space hCH) := by
  have : ZeroDimensionalSpace (Base hCH) := kunen_zero
  exact (Homeomorph.fixedPointProperty_iff (ConeKunenLine.homeoOnePoint (hCH := hCH))).mpr
    fixedPoint

open MrowkaQSetConstruction

theorem mrowka_dimension : DimAtMostOneSpace (ConeMrowkaQSet.Space hMA hNCH) :=
  (Homeomorph.dimAtMostOneSpace_iff
    (ConeMrowkaQSet.homeoOnePoint (hMA := hMA) (hNCH := hNCH))).mpr dimension

theorem mrowka_contractible : ContractibleSpace (ConeMrowkaQSet.Space hMA hNCH) := by
  have : ContractibleSpace (Fan (MrowkaQSet cantorQ)) := contractible
  exact (ConeMrowkaQSet.homeoOnePoint (hMA := hMA) (hNCH := hNCH)).contractibleSpace

theorem mrowka_fixed : FixedPointProperty (ConeMrowkaQSet.Space hMA hNCH) :=
  (Homeomorph.fixedPointProperty_iff
    (ConeMrowkaQSet.homeoOnePoint (hMA := hMA) (hNCH := hNCH))).mpr fixedPoint

end TopologyByExample.OstaszewskiFan
