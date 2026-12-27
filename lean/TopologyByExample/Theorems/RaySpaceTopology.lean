/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.RaySpace
public import TopologyByExample.Theorems.RayResolutionArcs
public import TopologyByExample.Theorems.RayResolutionCompact
public import TopologyByExample.Theorems.RayResolutionContraction
public import TopologyByExample.Theorems.RayResolutionDimension

/-!
# Topological properties of the ray space

A ray space is first countable, locally arc connected and locally
contractible. Second countability and Lindelöfness are equivalent to
countability of the input. Hausdorffness and finite covering dimension
are equivalent to the R₀ axiom on the input.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RaySpace

variable {X : Type*} [TopologicalSpace X]

attribute [local instance] rayOrder

/-- Every point has a countable neighbourhood basis. -/
theorem firstCountable : FirstCountableTopology (RaySpace X) :=
  RayResolution.firstCountable (P := X)

/-- Second countability detects countability of the input. -/
theorem secondCountable_iff : SecondCountableTopology (RaySpace X) ↔ Countable X :=
  RayResolution.secondCountable_iff (P := X)

/-- Lindelöfness also detects countability of the input. -/
theorem lindelof_iff : LindelofSpace (RaySpace X) ↔ Countable X :=
  RayResolution.lindelof_iff (P := X)

/-- A basis of arc connected sets. -/
theorem locallyArcConnected : LocallyArcConnectedSpace (RaySpace X) :=
  RayResolution.locallyArcConnectedSpace (P := X)

/-- A basis of open contractible sets. -/
theorem localContractible : LocalHomotopy.LocalContractible (RaySpace X) :=
  RayResolution.localContractible (P := X)

/-- Finiteness of each strict specialisation cone characterises local compactness. -/
theorem locallyCompact_iff : LocallyCompactSpace (RaySpace X) ↔
    ∀ x : X, {y | y ⤳ x ∧ ¬ x ⤳ y}.Finite :=
  RayResolution.locallyCompact_iff (P := X)

/-- A single compact neighbourhood at every point gives a basis of compact
neighbourhoods in a ray space. -/
theorem weaklyLocallyCompact_iff :
    WeaklyLocallyCompactSpace (RaySpace X) ↔ LocallyCompactSpace (RaySpace X) :=
  (RayResolution.weaklyLocallyCompact_iff (P := X)).trans RayResolution.locallyCompact_iff.symm

/-- Finitely many labels suffice for local compactness. -/
theorem locallyCompact_of_finite [Finite X] : LocallyCompactSpace (RaySpace X) :=
  locallyCompact_iff.mpr fun _ ↦ toFinite _

/-- A ray space is Hausdorff exactly when the input is R₀. -/
theorem t2_iff : T2Space (RaySpace X) ↔ R0Space X := by
  refine (RayResolution.t2_iff (P := X)).trans ⟨fun h ↦ ⟨⟨fun x y hxy ↦ ?_⟩⟩, ?_⟩
  · exact by_contra fun hyx ↦ h y x ⟨hxy, hyx⟩
  intro _ p q h
  exact h.2 (show q ⤳ p from h.1).symm

/-- A ray space has dimension at most one exactly when the input is R₀. -/
theorem dimAtMostOne_iff : DimAtMostOneSpace (RaySpace X) ↔ R0Space X :=
  (RayResolution.dimAtMostOne_iff (P := X)).trans t2_iff

/-- A ray space has finite dimension exactly when the input is R₀. -/
theorem finiteDimensional_iff : FiniteDimensionalSpace (RaySpace X) ↔ R0Space X :=
  (RayResolution.finiteDimensional_iff (P := X)).trans t2_iff

end TopologyByExample.RaySpace
