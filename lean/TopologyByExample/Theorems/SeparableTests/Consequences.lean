/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparableTests.Refinement
public import TopologyByExample.Theorems.DimensionPointClosures

/-!
# Point closure criteria for hereditary separability in finite dimension

Several hypotheses on the specialisation order suffice for countable
metacompactness via the criterion for singleton closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.SeparableTests

open Set Topology

universe u

variable {X : Type u} [TopologicalSpace X]

variable [HereditarilySeparableSpace X] [FiniteDimensionalSpace X]

/-- It suffices to have compact singleton closures. -/
theorem of_compact (hp : SetTheory.PFAFor.{u})
    (hc : ∀ x : X, IsCompact (closure {x})) : CountablyMetacompactSpace X :=
  (criterion hp).mpr fun x ↦ (hc x).isCountablyCompact

/-- In an R₀ space, this requires no further condition. -/
theorem of_r0 [R0Space X] (hp : SetTheory.PFAFor.{u}) : CountablyMetacompactSpace X :=
  of_compact hp fun _ ↦ isCompact_closure_singleton

/-- Closed discrete kernels give closed specialisations. -/
theorem of_d (hp : SetTheory.PFAFor.{u}) (hd : VanDouwenDSpace X) :
    CountablyMetacompactSpace X :=
  of_compact hp (Escape.kernel_points hd)

/-- The fixed point property also supplies closed specialisations. -/
theorem of_fixed [FixedPointProperty X] (hp : SetTheory.PFAFor.{u}) :
    CountablyMetacompactSpace X :=
  of_compact hp Escape.fixed_points

/-- A periodic action with finitely many orbits suffices. -/
theorem of_orbits [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X]
    (hp : SetTheory.PFAFor.{u}) : CountablyMetacompactSpace X :=
  of_compact hp Escape.orbit_points

end TopologyByExample.SeparableTests
