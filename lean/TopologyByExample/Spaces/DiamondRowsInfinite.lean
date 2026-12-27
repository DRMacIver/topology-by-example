/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsSize
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.DiscreteKernels
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Infinite countable powers and their symmetries

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DiamondRows

open Tsaban

namespace MatchedRun

variable (C : MatchedRun) (J : Type) [Countable J] [Infinite J]

private def reindex : (J → C.Space) ≃ₜ (ℕ → C.Space) :=
  Homeomorph.piCongrLeft (Y := fun _ ↦ C.Space)
    (Classical.choice (Cardinal.eq.mp ((mk_eq_aleph0 J).trans mk_nat.symm)))

/-- A compact neighbourhood in the product would project onto the whole
noncompact row space in some coordinate. -/
theorem nowhere : NowhereLocallyCompactSpace (J → C.Space) :=
  (Homeomorph.nowhereLocallyCompactSpace_iff (C.reindex J)).mpr
    (PolishSpaces.piNat_nowhereLocallyCompact fun _ ↦
      C.not_vanDouwenDSpace VanDouwenDSpace.of_compact_t0)

/-- Independent swaps of disjoint pairs give uncountably many homeomorphisms. -/
theorem many : ¬ CountableHomeomorphismGroup (J → C.Space) := by
  have := C.uncountable
  exact fun h ↦ HomeoGroups.countablePower_not_countableHomeo
    ((Homeomorph.countableHomeomorphismGroup_iff (C.reindex J)).mp h)

/-- Transpositions with a single common coordinate fail to commute. -/
theorem noncommutative : ¬ AbelianHomeomorphismGroup (J → C.Space) := by
  have := C.uncountable
  exact fun h ↦ HomeoGroups.countablePower_not_abelian
    ((Homeomorph.abelianHomeomorphismGroup_iff (C.reindex J)).mp h)

/-- An infinite shift of the coordinates has infinite order. -/
theorem shift : ¬ TorsionHomeomorphismGroup (J → C.Space) := by
  have := C.uncountable
  exact fun h ↦ HomeoGroups.countablePower_not_torsion
    ((Homeomorph.torsionHomeomorphismGroup_iff (C.reindex J)).mp h)

end MatchedRun

end TopologyByExample.DiamondRows
