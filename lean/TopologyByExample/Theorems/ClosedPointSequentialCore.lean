/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequenceClosed
public import TopologyByExample.Theorems.OrbitMinima
public import TopologyByExample.Theorems.AlphaCwhTypeMinimal
public import TopologyByExample.Theorems.TinyBundle048
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.AlphaCwhTypeCovers
public import TopologyByExample.Theorems.CurveTestApplications
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Closed compact neighbourhoods from sequentiality and core compactness

The closed points form a Hausdorff retract. Core compactness descends
to the retract, and compact neighbourhoods pull back.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ClosedPointRetraction

open CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

theorem relative (r : ClosedPointRetraction X)
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    LocallyRelativelyCompactSpace X := by
  have := r.t2
  have : WeaklyLocallyCompactSpace (Points X) := by
    rcases hl with h | h
    · exact r.weaklyLocallyCompact
    have : CoreCompactSpace (Points X) :=
      coreCompactSpace_of_retract _ _ continuous_subtypeVal r.continuous r.fixes
    have : SoberSpace (Points X) := soberSpace_of_t2Space
    have : LocallyCompactSpace (Points X) := locallyCompactSpace_of_sober_of_coreCompact
    infer_instance
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (r.r x)
  have hn : r.r ⁻¹' K ∈ 𝓝 x := r.continuous.continuousAt.preimage_mem_nhds hx
  exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hn,
    (r.isCompact_preimage hk).of_isClosed_subset isClosed_closure
      (closure_minimal interior_subset (hk.isClosed.preimage r.continuous))⟩

theorem pseudo_fixed [PseudonormalSpace X] [CoreCompactSpace X] [FixedPointProperty X] :
    LocallyRelativelyCompactSpace X :=
  MinimalCompact.core (MinimalCompact.small_closed_points closed_fixed_points)

theorem pseudo_orbits [PseudonormalSpace X] [CoreCompactSpace X] [TorsionHomeomorphismGroup X]
    [FinitelyManyOrbitsSpace X] : LocallyRelativelyCompactSpace X :=
  MinimalCompact.core (MinimalCompact.smallClasses OrbitMinima.compact_closure
    NetworkMultiplicity.torsion)

variable [SequentialSpace X] [CollectionwiseHausdorffSpace X]

theorem relative_seq (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    LocallyRelativelyCompactSpace X :=
  (of_sequential_cwh pts).some.relative hl

theorem relative_orbits [T0Space X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    LocallyRelativelyCompactSpace X :=
  relative_seq closed_orbit_points hl

theorem relative_fixed [FixedPointProperty X]
    (hl : WeaklyLocallyCompactSpace X ∨ CoreCompactSpace X) :
    LocallyRelativelyCompactSpace X :=
  relative_seq closed_fixed_points hl

variable [T0Space X] [CountablyMetacompactSpace X] [CoreCompactSpace X]

theorem relative_layers [CountableDimensionalSpace X] : LocallyRelativelyCompactSpace X := by
  refine relative_seq (fun x ↦ ?_) (.inr inferInstance)
  obtain ⟨p, hp, hx⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨p, hx, hp⟩

theorem relative_dispersion [HasCountableDispersionSet X] : LocallyRelativelyCompactSpace X := by
  refine relative_seq (fun x ↦ ?_) (.inr inferInstance)
  obtain ⟨p, hp, hx⟩ := CompactCurveTests.ofCountable x
  exact ⟨p, specializes_iff_mem_closure.mp hx, hp⟩

end TopologyByExample.ClosedPointRetraction
