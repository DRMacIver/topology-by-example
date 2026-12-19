/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.GoodManifoldPairs
import TopologyByExample.Theorems.LeafBundle029
import TopologyByExample.Theorems.SeparableCdhOrbits
import TopologyByExample.Theorems.SparseTwin041
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.TinyBundle063

/-!
# Reducing two questions about local homogeneity

The first reduction changes the witness by at most an isolated point. The second
uses successively the open orbits and the open connected components of each orbit
which is not totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.HomeoGroups

open PolishSpaces CdhLocallyCompact

/-- For periodic locally moving spaces the obstruction to bihomogeneity can be
replaced by infinitude. The two witnesses need not coincide. -/
public theorem exists_slh_torsion_not_bihomogeneous_iff :
    (∃ (X : Type) (_ : TopologicalSpace X), ¬BihomogeneousSpace X ∧
      StronglyLocallyHomogeneousSpace X ∧ T0Space X ∧ TorsionHomeomorphismGroup X) ↔
    ∃ (X : Type) (_ : TopologicalSpace X), T0Space X ∧ TorsionHomeomorphismGroup X ∧
      StronglyLocallyHomogeneousSpace X ∧ ¬Finite X := by
  constructor
  · rintro ⟨X, t, hn, hs, h₀, ht⟩
    refine ⟨X, t, h₀, ht, hs, fun hf ↦ hn ?_⟩
    have : OpenOrbitsSpace X := slh_openOrbits
    have : T1Space X := t1Space_iff_t0Space_and_r0Space.mpr
      ⟨h₀, r0Space_of_openOrbits_torsion⟩
    have : DiscreteTopology X := inferInstance
    have : StronglyTwoHomogeneousSpace X := discrete_stronglyTwoHomogeneous
    exact stronglyTwoHomogeneous_bihomogeneous
  · rintro ⟨X, t, h₀, ht, hs, hi⟩
    by_cases hb : BihomogeneousSpace X
    · have : Infinite X := not_finite_iff_infinite.mp hi
      have : HomogeneousSpace X := bihomogeneous_homogeneous
      have h : ¬HasIsolatedPoint X := by
        intro hp
        have : DiscreteTopology X := homogeneous_hasIsolatedPoint_discrete
        exact hi discrete_torsionHomeo_finite
      have : TorsionHomeomorphismGroup Unit := subsingleton_torsionHomeomorphismGroup
      refine ⟨X ⊕ Unit, inferInstance, ?_, sum_unit_slh_iff.mpr hs, inferInstance,
        sum_torsion_of_inv (sum_preserves_inl_of_noIso_discrete h)⟩
      intro hbi
      exact sum_unit_not_homogeneous h bihomogeneous_homogeneous
    · exact ⟨X, t, hb, hs, h₀, ht⟩

private theorem slh_on_homogeneous_piece
    (h : ∀ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y → ConnectedSpace Y →
      MetrizableSpace Y → CountableDenseHomogeneousSpace Y → StronglyLocallyHomogeneousSpace Y)
    (X : Type) [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    [CountableDenseHomogeneousSpace X] [HomogeneousSpace X] :
    StronglyLocallyHomogeneousSpace X := by
  by_cases hd : TotallyDisconnectedSpace X
  · have : OpenOrbitsSpace X := homogeneous_openOrbits
    exact openOrbits_zeroDimensional_slh
  have ho := homogeneous_cdh_components_open hd
  apply StronglyLocallyHomogeneousSpace.of_open_cover
  intro x
  have hc : CompactSpace (connectedComponent x) :=
    isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  have hn : ConnectedSpace (connectedComponent x) :=
    isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  exact ⟨_, ho x, mem_connectedComponent, h _ _ hc hn inferInstance (cdh_component_of_open ho x)⟩

/-- Testing strong local homogeneity of compact metrizable CDH spaces reduces to
testing connected ones. -/
public theorem compact_cdh_slh_iff_connected :
    (∀ (X : Type) (_ : TopologicalSpace X), CompactSpace X → ConnectedSpace X →
      MetrizableSpace X → CountableDenseHomogeneousSpace X → StronglyLocallyHomogeneousSpace X) ↔
    ∀ (X : Type) (_ : TopologicalSpace X), CompactSpace X → MetrizableSpace X →
      CountableDenseHomogeneousSpace X → StronglyLocallyHomogeneousSpace X := by
  refine ⟨?_, fun h X t hc _ ↦ h X t hc⟩
  intro h X t hc hm hd
  have : OpenOrbitsSpace X := SeparableCdhOrbits.openOrbits
  apply StronglyLocallyHomogeneousSpace.of_open_cover
  intro x
  have ho : IsClopen (orbit x) :=
    CdhOrbits.isClopen_of_invariant fun e _ ↦ (map_mem_orbit_iff e).symm
  have : CompactSpace (orbit x) := isCompact_iff_compactSpace.mp ho.isClosed.isCompact
  have := CdhOrbits.homogeneous_orbit x
  have := CdhOrbits.cdh_orbit x
  exact ⟨_, ho.isOpen, mem_orbit_self x, slh_on_homogeneous_piece h _⟩

end TopologyByExample.HomeoGroups
