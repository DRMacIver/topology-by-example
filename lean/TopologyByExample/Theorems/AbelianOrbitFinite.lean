/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianMinimal
public import TopologyByExample.Theorems.AbelianOrbitCore
public import TopologyByExample.Theorems.CompactAbelianFinite

/-!
# Finite-orbit compact metrizable spaces with abelian torsion homeomorphism group

An infinite such space would contain an infinite clopen homogeneous subspace
whose own homeomorphism group is abelian, which is impossible by compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open AbelianOrbit TopologicalSpace

/-- A compact metrizable space with finitely many orbits and abelian torsion
homeomorphism group is finite. -/
theorem finite_of_compact_metrizable_abelian_torsion_finiteOrbits {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X] [AbelianHomeomorphismGroup X]
    [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] : Finite X := by
  by_contra h
  have : Infinite X := ⟨h⟩
  obtain ⟨x, hi, hc, hd⟩ := exists_clopen_hull (X := X)
  have : CompactSpace (hull x) := isCompact_iff_compactSpace.mp hc.isClosed.isCompact
  have := abelianHomeomorphismGroup_of_isClopen hc
  have := finite_orbits_hull x
  have := homogeneous_of_dense_orbits (dense_orbits_hull x hd)
  exact hi (Set.finite_coe_iff.mp (compact_t2_homogeneous_abelian_finite (X := hull x)))

end TopologyByExample.HomeoGroups
