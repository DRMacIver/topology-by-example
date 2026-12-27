/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointEquivalence
public import TopologyByExample.Theorems.CpExtraVector
public import TopologyByExample.Theorems.CpClopen
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.CpExtraDimension

/-!
# Target conditions for vector and dimension properties

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] (I : System D)

open PointwiseFunctionSpace

theorem function_zero [ZeroDimensionalSpace Y] : ZeroDimensionalSpace (I.Functions Y) :=
  (Homeomorph.zeroDimensionalSpace_iff (I.presentation Y)).mp (zeroDimensional inferInstance)

theorem function_vector [RealVectorTopologySpace Y] : RealVectorTopologySpace (I.Functions Y) :=
  (Homeomorph.vectorTopology_iff (I.presentation Y)).mp (realVectorTopology inferInstance)

variable [T2Space Y] (h : ¬ TotallyPathDisconnectedSpace Y)

include h

theorem function_not_weaklyInfinite (hi : ¬Finite I.Domain) :
    ¬WeaklyInfiniteDimensionalSpace (I.Functions Y) := by
  intro hd
  have ht := (Homeomorph.weaklyInfiniteDimensionalSpace_iff (I.presentation Y)).mpr hd
  exact h ((finite_or_totallyPathDisconnected_of_weaklyInfinite
    inferInstance inferInstance inferInstance ht).resolve_left hi)

theorem function_not_countableDimensional (hi : ¬Finite I.Domain) :
    ¬CountableDimensionalSpace (I.Functions Y) := by
  intro hd
  have ht := (Homeomorph.countableDimensionalSpace_iff (I.presentation Y)).mpr hd
  exact h ((finite_or_totallyPathDisconnected_of_countableDimensional
    inferInstance inferInstance inferInstance ht).resolve_left hi)

theorem function_not_finiteDimensional (hi : ¬Finite I.Domain) :
    ¬FiniteDimensionalSpace (I.Functions Y) := by
  intro hd
  have ht := (Homeomorph.finiteDimensionalSpace_iff (I.presentation Y)).mpr hd
  exact h ((finite_or_totallyPathDisconnected_of_finiteDimensional
    inferInstance inferInstance inferInstance ht).resolve_left hi)

end System

end TopologyByExample.IdealPoint
