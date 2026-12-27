/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlaneDendrites
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticConnectivity

/-!
# Retractions and dendrites for quadratic maps

The filled Julia set is a monotone retract of the plane exactly when
the Julia set is locally connected. In that case the Julia set itself
has the fixed-point property exactly when the two sets coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

universe u

variable {c : ℂ}

/-- A locally connected Julia set gives a connected filled Julia set. -/
theorem isConnected_filledJuliaSet_of_locallyConnectedSpace
    [LocallyConnectedSpace (juliaSet c)] : IsConnected (filledJuliaSet c) :=
  isConnected_filledJuliaSet_of_mem mem_mandelbrotSet_of_locallyConnectedSpace_juliaSet

/-- Monotone retractions onto a filled Julia set detect local connectedness. -/
theorem exists_monotoneRetraction_filledJuliaSet_iff (c : ℂ) :
    (∃ r : ℂ → ℂ, IsMonotoneRetraction r (filledJuliaSet c)) ↔
      LocallyConnectedSpace (juliaSet c) := by
  rw [exists_monotoneRetraction_iff (isCompact_filledJuliaSet c),
    locallyConnectedSpace_filledJuliaSet_iff_juliaSet]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨isConnected_filledJuliaSet_of_locallyConnectedSpace,
    (isConnected_compl_filledJuliaSet c).isPreconnected, h⟩⟩

/-- The extension property of a filled Julia set detects local connectedness. -/
theorem tietzeExtension_filledJuliaSet_iff (c : ℂ) :
    TietzeExtension.{0, 0} (filledJuliaSet c) ↔ LocallyConnectedSpace (juliaSet c) := by
  rw [← exists_monotoneRetraction_filledJuliaSet_iff,
    exists_monotoneRetraction_iff (isCompact_filledJuliaSet c),
    tietzeExtension_iff_of_isCompact (isCompact_filledJuliaSet c)]

/-- Dendritic filled Julia sets are characterised by local connectedness
and the absence of bounded Fatou components. -/
theorem dendriteSpace_filledJuliaSet_iff (c : ℂ) :
    DendriteSpace (filledJuliaSet c) ↔
      LocallyConnectedSpace (juliaSet c) ∧ interior (filledJuliaSet c) = ∅ := by
  rw [dendriteSpace_iff_of_isCompact (isCompact_filledJuliaSet c),
    locallyConnectedSpace_filledJuliaSet_iff_juliaSet]
  exact ⟨fun h ↦ ⟨h.2.1, h.2.2.2⟩, fun ⟨hl, he⟩ ↦
    ⟨isConnected_filledJuliaSet_of_locallyConnectedSpace, hl,
      (isConnected_compl_filledJuliaSet c).isPreconnected, he⟩⟩

section

variable [LocallyConnectedSpace (juliaSet c)]

/-- Locally connected filled Julia sets are absolute extensors for normal spaces. -/
theorem tietzeExtension_filledJuliaSet : TietzeExtension.{u, 0} (filledJuliaSet c) := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  exact tietzeExtension_of_isPreconnected_compl (isCompact_filledJuliaSet c)
    isConnected_filledJuliaSet_of_locallyConnectedSpace
    (isConnected_compl_filledJuliaSet c).isPreconnected

/-- Locally connected filled Julia sets are contractible. -/
theorem contractibleSpace_filledJuliaSet : ContractibleSpace (filledJuliaSet c) := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  exact contractibleSpace_of_isPreconnected_compl (isCompact_filledJuliaSet c)
    isConnected_filledJuliaSet_of_locallyConnectedSpace
    (isConnected_compl_filledJuliaSet c).isPreconnected

/-- Every self-map of a locally connected filled Julia set has a fixed point
if it is continuous. -/
theorem fixedPointProperty_filledJuliaSet : FixedPointProperty (filledJuliaSet c) := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  exact (fixedPointProperty_iff_contractibleSpace_of_isCompact (isCompact_filledJuliaSet c)).mpr
    contractibleSpace_filledJuliaSet

/-- Bounded Fatou components obstruct the fixed-point property on the Julia set. -/
theorem fixedPointProperty_juliaSet_iff :
    FixedPointProperty (juliaSet c) ↔ interior (filledJuliaSet c) = ∅ := by
  have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr inferInstance
  exact fixedPointProperty_frontier_iff_interior_eq_empty (isCompact_filledJuliaSet c)
    isConnected_filledJuliaSet_of_locallyConnectedSpace
    (isConnected_compl_filledJuliaSet c).isPreconnected

/-- Simple connectedness and the fixed-point property coincide in this case. -/
theorem simplyConnectedSpace_juliaSet_iff :
    SimplyConnectedSpace (juliaSet c) ↔ interior (filledJuliaSet c) = ∅ :=
  (fixedPointProperty_iff_simplyConnectedSpace_of_isCompact
    (isCompact_juliaSet c)).symm.trans fixedPointProperty_juliaSet_iff

/-- Contractibility and the fixed-point property coincide in this case. -/
theorem contractibleSpace_juliaSet_iff :
    ContractibleSpace (juliaSet c) ↔ interior (filledJuliaSet c) = ∅ :=
  (fixedPointProperty_iff_contractibleSpace_of_isCompact
    (isCompact_juliaSet c)).symm.trans fixedPointProperty_juliaSet_iff

end

/-- The Julia set is a dendrite exactly when it is locally connected and
the filled Julia set has empty interior. -/
theorem dendriteSpace_juliaSet_iff (c : ℂ) :
    DendriteSpace (juliaSet c) ↔
      LocallyConnectedSpace (juliaSet c) ∧ interior (filledJuliaSet c) = ∅ := by
  refine ⟨fun h ↦ ?_, fun ⟨hl, he⟩ ↦ ?_⟩
  · have := h.2.2.2.1
    exact ⟨this, fixedPointProperty_juliaSet_iff.mp h.fixedPointProperty⟩
  · have := (locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr hl
    exact (dendriteSpace_frontier_iff_interior_eq_empty (isCompact_filledJuliaSet c)
      isConnected_filledJuliaSet_of_locallyConnectedSpace
      (isConnected_compl_filledJuliaSet c).isPreconnected).mpr he

/-- The Julia set is a dendrite exactly when its filled Julia set is. -/
theorem dendriteSpace_juliaSet_iff_filledJuliaSet (c : ℂ) :
    DendriteSpace (juliaSet c) ↔ DendriteSpace (filledJuliaSet c) := by
  rw [dendriteSpace_juliaSet_iff, dendriteSpace_filledJuliaSet_iff]

end TopologyByExample
