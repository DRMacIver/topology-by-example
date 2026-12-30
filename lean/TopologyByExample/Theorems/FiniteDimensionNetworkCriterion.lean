/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDimensionNetwork
public import TopologyByExample.Theorems.DimensionPointClosures
public import TopologyByExample.Theorems.ClosedPointCovering
import TopologyByExample.Theorems.NetworkExtent
import TopologyByExample.Theorems.VectorQuotient
import Mathlib.Tactic.TypeStar

/-!
# A point closure criterion for countable metacompactness in finite dimension

Pass to the Kolmogorov quotient to remove the separation hypothesis and
apply the criterion to spaces with closed specialisations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set SeparationQuotient

namespace TopologyByExample.SigmaLocallyFiniteNetwork

variable {X : Type*} [TopologicalSpace X] [FiniteDimensionalSpace X] [SigmaLocallyFiniteNetwork X]

/-- In finite dimension with a σ-locally finite network, countable metacompactness
is equivalent to compactness of every singleton closure. -/
theorem countablyMetacompact_iff_compact_point_closures :
    CountablyMetacompactSpace X ↔ ∀ x : X, IsCompact (closure ({x} : Set X)) := by
  refine ⟨fun _ ↦ compact_point_closure, fun h ↦ ?_⟩
  have : SigmaLocallyFiniteNetwork (SeparationQuotient X) :=
    of_isInducing KolmogorovQuotient.isInducing_mkSection
  have : FiniteDimensionalSpace (SeparationQuotient X) :=
    KolmogorovQuotient.finiteDimensional_iff.mpr inferInstance
  refine KolmogorovQuotient.countablyMetacompactSpace_iff.mp
    (countablyMetacompact_t0 fun p ↦ ?_)
  obtain ⟨x, rfl⟩ := surjective_mk p
  simpa only [image_mk_closure, image_singleton] using (h x).image continuous_mk

/-- The R₀ axiom makes each point closure compact. -/
theorem countablyMetacompact_of_r0 [R0Space X] : CountablyMetacompactSpace X :=
  countablyMetacompact_iff_compact_point_closures.mpr fun _ ↦ isCompact_closure_singleton

/-- Closed specialisations supplied by the D-space property suffice. -/
theorem countablyMetacompact_of_dSpace (hd : VanDouwenDSpace X) :
    CountablyMetacompactSpace X :=
  countablyMetacompact_iff_compact_point_closures.mpr (Escape.kernel_points hd)

/-- The fixed point property also provides closed specialisations. -/
theorem countablyMetacompact_of_fixedPoints [FixedPointProperty X] :
    CountablyMetacompactSpace X :=
  countablyMetacompact_iff_compact_point_closures.mpr Escape.fixed_points

/-- Finitely many orbits and a torsion homeomorphism group suffice. -/
theorem countablyMetacompact_of_torsion [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X] :
    CountablyMetacompactSpace X :=
  countablyMetacompact_iff_compact_point_closures.mpr Escape.orbit_points

/-- Local relative compactness also ensures compact point closures. -/
theorem countablyMetacompact_of_locallyRelativelyCompact [LocallyRelativelyCompactSpace X] :
    CountablyMetacompactSpace X :=
  countablyMetacompact_iff_compact_point_closures.mpr
    isCompact_closure_singleton_of_locallyRelativelyCompact

end TopologyByExample.SigmaLocallyFiniteNetwork
