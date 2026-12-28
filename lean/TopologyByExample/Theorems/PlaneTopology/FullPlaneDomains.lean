/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlaneCharts
public import TopologyByExample.Theorems.PlaneTopology.FilledComponents
public import TopologyByExample.Theorems.PlaneTopology.MonotoneDomains
import TopologyByExample.Theorems.HomeomorphicComponents
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import TauCetiPlane.Analysis.Complex.Conformal.SimplyConnected

/-!
# Components of open subsets of the plane without holes

For a set containing its filled hull, each connected component
contains its own filled hull. When the set is open, each component
therefore has a chart onto the whole plane. This includes the
interior of a bounded set with connected complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TauCeti TopologicalSpace

namespace TopologyByExample

variable {U K : Set ℂ}

/-- A connected open plane set containing all its bounded complementary
components is a copy of the plane. -/
theorem homeomorph_complex_of_open_full (ho : IsOpen U) (hc : IsConnected U)
    (hu : filledHull U ⊆ U) : Nonempty (U ≃ₜ ℂ) :=
  homeomorph_complex_of_isSimplyConnected ho (isSimplyConnected_of_filledHull_subset ho hc hu)

/-- Open subsets of the plane without holes have plane components. -/
theorem component_homeomorph_complex_of_open_full (ho : IsOpen U)
    (hu : filledHull U ⊆ U) (x : U) : Nonempty (connectedComponent x ≃ₜ ℂ) :=
  component_homeomorph_complex_of_isSimplyConnected ho x
    (isSimplyConnected_of_filledHull_subset ho.connectedComponentIn
      (isConnected_connectedComponentIn_iff.mpr x.property)
      (filledHull_connectedComponentIn hu x.property).subset)

/-- An open plane set without holes is a topological sum of planes. -/
theorem homeomorph_components_prod_of_open_full (ho : IsOpen U) (hu : filledHull U ⊆ U) :
    Nonempty (U ≃ₜ ConnectedComponents U × ℂ) := by
  have := ho.locallyConnectedSpace
  obtain ⟨e⟩ := HomeoGroups.equal_components fun x : U ↦
    (component_homeomorph_complex_of_open_full ho hu x).map Homeomorph.symm
  exact ⟨e.symm⟩

/-- A bounded set with connected complement has full interior. -/
theorem filledHull_interior_eq_of_isPreconnected_compl (hb : Bornology.IsBounded K)
    (hu : IsPreconnected Kᶜ) : filledHull (interior K) = interior K := by
  apply filledHull_eq_of_isPreconnected_compl (hb.subset interior_subset)
  rw [← closure_compl]
  exact hu.closure

/-- If a bounded set with connected complement has infinitely many
interior components, its interior is a countable disjoint union of planes. -/
theorem homeomorph_nat_prod_complex_of_isPreconnected_compl (hb : Bornology.IsBounded K)
    (hu : IsPreconnected Kᶜ) [Infinite (ConnectedComponents (interior K))] :
    Nonempty (interior K ≃ₜ ℕ × ℂ) := by
  have : LocallyConnectedSpace (interior K) := isOpen_interior.locallyConnectedSpace
  have hf := filledHull_interior_eq_of_isPreconnected_compl hb hu
  exact HomeoGroups.homeomorph_nat_prod_of_infinite_components fun x ↦
    (component_homeomorph_complex_of_open_full isOpen_interior hf.subset x).map Homeomorph.symm

end TopologyByExample
