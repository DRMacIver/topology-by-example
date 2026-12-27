/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaAbsorption
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.ChoquetCharacterization

/-!
# Homeomorphisms of infinite order and the strong Choquet game

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

/-- Absorbing a countable power supplies a homeomorphism of infinite order. -/
theorem not_torsion {A X : Type} [TopologicalSpace X] [Infinite A]
    [Nontrivial X] {b : A → X} : ¬ TorsionHomeomorphismGroup (sigmaSet b) := by
  obtain ⟨e⟩ := absorbs b ℕ
  have : Nonempty (sigmaSet b) := ⟨base b⟩
  intro h
  have := (Homeomorph.torsionHomeomorphismGroup_iff e).mpr h
  exact HomeoGroups.countablePower_not_torsion (X := X)
    (HomeoGroups.prod_torsion_reflects (X := ℕ → X) (Y := sigmaSet b)).1

/-- The whole space can be used as a single countably compact piece. -/
theorem stronglyChoquet_of_regular_countablyCompact {Y : Type*} [TopologicalSpace Y]
    [RegularSpace Y] [CountablyCompactSpace Y] : StronglyChoquetSpace Y := by
  refine StronglyChoquetSpace.of_countablyCompact_pieces fun K _ hk ↦
    ⟨univ, isOpen_univ, ?_, univ, CountablyCompactSpace.isCountablyCompact_univ, subset_univ _⟩
  rwa [univ_inter]

end TopologyByExample.HomogeneousSigma
