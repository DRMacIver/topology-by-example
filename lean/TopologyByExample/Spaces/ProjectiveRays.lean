/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionArcs
public import TopologyByExample.Theorems.RayResolutionTests
public import TopologyByExample.Theorems.RayResolutionLifts
public import TopologyByExample.Theorems.FiniteHomotopyExamples
import TopologyByExample.Theorems.FiniteT0
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Rays over the finite projective plane

Apply the ray construction to the finite space of nonzero sign triples
modulo reversal. The resulting T₁ space has a countable dispersion set, is
locally arc connected and satisfies the compact Hausdorff subspace test.
The projection preserves the fundamental group of order two. In particular
both the fundamental group and integral first homology have torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

/-- One positive ray for each pair of opposite nonzero sign triples. -/
def ProjectiveRays := RayResolution.Space SignTriples.Space

namespace ProjectiveRays

attribute [local instance] SignTriples.finite SignTriples.t0

/-- Use the specialization order on the finite space underlying the rays. -/
local instance : PartialOrder SignTriples.Space := specializationOrder _
local instance : Topology.IsUpperSet SignTriples.Space :=
  FiniteT0.isUpperSet_specializationOrder _

instance : TopologicalSpace ProjectiveRays :=
  inferInstanceAs (TopologicalSpace (RayResolution.Space SignTriples.Space))

instance : T1Space ProjectiveRays :=
  inferInstanceAs (T1Space (RayResolution.Space SignTriples.Space))

/-- Delete all rational heights on the finitely many rays. -/
theorem countableDispersion : HasCountableDispersionSet ProjectiveRays :=
  RayResolution.countableDispersion (P := SignTriples.Space)

/-- Arc-connected open sets form a basis. -/
theorem locallyArcConnected : LocallyArcConnectedSpace ProjectiveRays :=
  RayResolution.locallyArcConnectedSpace (P := SignTriples.Space)

/-- Compact Hausdorff subspaces detect closedness. -/
theorem kThree : CompactTests.KThree ProjectiveRays :=
  RayResolution.kThree (P := SignTriples.Space)

/-- The projection to the finite sign quotient. -/
def projection : C(ProjectiveRays, SignTriples.Space) :=
  RayResolution.projection (P := SignTriples.Space)

/-- Maps of metrizable pairs lift through the projection. -/
theorem lifts : LiftsMetrizablePairs projection :=
  RayResolution.lifts (P := SignTriples.Space)

/-- Paths in the finite sign quotient lift with prescribed endpoints. -/
theorem pathConnected : PathConnectedSpace ProjectiveRays := by
  obtain ⟨p⟩ := SignTriples.nonempty
  have : Nonempty ProjectiveRays := ⟨⟨p, 1, zero_lt_one⟩⟩
  have := SignTriples.path_connected
  have := LiftsMetrizablePairs.pathPreconnectedSpace lifts
  exact PathPreconnectedSpace.pathConnectedSpace

/-- The fundamental group at every point is cyclic of order two. -/
theorem fundamentalGroup (x : ProjectiveRays) :
    Nonempty (FundamentalGroup ProjectiveRays x ≃* Multiplicative (ZMod 2)) := by
  obtain ⟨e⟩ := SignTriples.fundamentalGroup (projection x)
  exact ⟨(LiftsMetrizablePairs.fundamentalGroupEquiv lifts x).trans e⟩

attribute [local instance] pathConnected

/-- The nontrivial element of each fundamental group has order two. -/
theorem not_torsionFreeFundamentalGroup : ¬ TorsionFreeFundamentalGroupSpace ProjectiveRays :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.1

/-- Abelianization preserves the element of order two. -/
theorem not_torsionFreeHomology : ¬ TorsionFreeHomologySpace ProjectiveRays :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.2.1

end ProjectiveRays

end TopologyByExample
