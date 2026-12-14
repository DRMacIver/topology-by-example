/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupBoost

/-!
# Adjoining an isolated point to a space with compact components

The new point is fixed by every homeomorphism. Each old component remains
in the original summand, where a retraction identifies it with its old copy.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

/-- Adding a unique isolated point preserves the abelian torsion group condition,
infinitely many open orbits and compactness of connected components. -/
theorem sum_unit_components {Y : Type} [TopologicalSpace Y] (h : ¬HasIsolatedPoint Y)
    [AbelianHomeomorphismGroup Y] [TorsionHomeomorphismGroup Y] [OpenOrbitsSpace Y]
    (hn : ¬FinitelyManyOrbitsSpace Y) (hc : ∀ y : Y, IsCompact (connectedComponent y)) :
    AbelianHomeomorphismGroup (Y ⊕ Unit) ∧ TorsionHomeomorphismGroup (Y ⊕ Unit) ∧
    OpenOrbitsSpace (Y ⊕ Unit) ∧ ¬FinitelyManyOrbitsSpace (Y ⊕ Unit) ∧
    ∀ x : Y ⊕ Unit, IsCompact (connectedComponent x) := by
  have hinv := sum_preserves_inl_of_noIso_discrete (Y := Unit) h
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have : TorsionHomeomorphismGroup Unit := subsingleton_torsionHomeomorphismGroup
  have : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace
  refine ⟨sum_abelian_of_inv hinv, sum_torsion_of_inv hinv, sum_openOrbits,
    fun _ ↦ hn (sum_finitelyManyOrbits_reflects_of_inv hinv).1, ?_⟩
  rintro (y | u)
  · have hr : Continuous (Sum.elim id (fun _ : Unit ↦ y)) :=
      continuous_id.sumElim continuous_const
    refine ((hc y).image continuous_inl).of_isClosed_subset isClosed_connectedComponent ?_
    intro z hz
    obtain ⟨w, rfl⟩ := isClopen_range_inl.connectedComponent_subset (mem_range_self y) hz
    exact ⟨w, hr.mapsTo_connectedComponent (Sum.inl y) hz, rfl⟩
  · exact (isCompact_range continuous_inr).of_isClosed_subset isClosed_connectedComponent
      (isClopen_range_inr.connectedComponent_subset (mem_range_self u))

end TopologyByExample.HomeoGroups
