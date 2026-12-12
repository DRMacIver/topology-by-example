/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Operators.Sum

/-!
# Adjoining one isolated point

For a space without isolated points, the new point is fixed by every homeomorphism.
The sum inherits strong local homogeneity and countable dense homogeneity exactly
when the starting space has the respective property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- Adjoining a single isolated point preserves and reflects strong local homogeneity. -/
theorem sum_unit_slh_iff :
    StronglyLocallyHomogeneousSpace (X ⊕ Unit) ↔ StronglyLocallyHomogeneousSpace X :=
  sum_slh_iff.trans (and_iff_left subsingleton_stronglyLocallyHomogeneousSpace)

/-- Adjoining an isolated point preserves countable dense homogeneity. -/
theorem sum_unit_cdh [CountableDenseHomogeneousSpace X] :
    CountableDenseHomogeneousSpace (X ⊕ Unit) := by
  have : CountableDenseHomogeneousSpace Unit :=
    PolishSpaces.countableDenseHomogeneous_of_subsingleton
  exact PolishSpaces.sum_countableDenseHomogeneous

/-- On spaces without isolated points the same construction reflects countable dense
homogeneity, even without a separability assumption. -/
theorem sum_unit_cdh_iff (h : ¬HasIsolatedPoint X) :
    CountableDenseHomogeneousSpace (X ⊕ Unit) ↔ CountableDenseHomogeneousSpace X := by
  refine ⟨fun hc ↦ ?_, fun _ ↦ sum_unit_cdh⟩
  by_cases hs : SeparableSpace X
  · exact ((PolishSpaces.sum_cdh_iff_of_noIsolatedPoint_discrete h).mp hc).1
  · exact not_separable_countableDenseHomogeneous hs

/-- Every homeomorphism fixes the newly adjoined point if there were no isolated points. -/
theorem sum_unit_fix (h : ¬HasIsolatedPoint X) (e : (X ⊕ Unit) ≃ₜ (X ⊕ Unit)) :
    e (Sum.inr ()) = Sum.inr () := by
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv (sum_preserves_inl_of_noIso_discrete h) e
  exact congrArg Sum.inr (Subsingleton.elim (g ()) ())

/-- Adjoining an isolated point to a crowded space gives the homeomorphism fixed-point property. -/
theorem sum_unit_hfpp (h : ¬HasIsolatedPoint X) :
    HomeomorphismFixedPointProperty (X ⊕ Unit) :=
  ⟨fun e ↦ ⟨Sum.inr (), sum_unit_fix h e⟩⟩

/-- Adjoining an isolated point to a nonempty crowded space destroys homogeneity. -/
theorem sum_unit_not_homogeneous [Nonempty X] (h : ¬HasIsolatedPoint X) :
    ¬HomogeneousSpace (X ⊕ Unit) :=
  sum_not_homogeneous_of_inv (sum_preserves_inl_of_noIso_discrete h)

/-- Adjoining an isolated point to a homogeneous space gives open homeomorphism orbits. -/
theorem sum_unit_openOrbits [HomogeneousSpace X] : OpenOrbitsSpace (X ⊕ Unit) := by
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  have : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace
  exact sum_openOrbits

/-- Nonmetrizability passes to the sum since the starting space embeds. -/
theorem sum_unit_not_metrizable (h : ¬MetrizableSpace X) :
    ¬MetrizableSpace (X ⊕ Unit) :=
  fun hm ↦ h (metrizableSpace_sum_iff.mp hm).1

/-- A homeomorphism of infinite order extends by fixing the new point. -/
theorem sum_unit_not_torsion (h : ¬TorsionHomeomorphismGroup X) :
    ¬TorsionHomeomorphismGroup (X ⊕ Unit) :=
  fun _ ↦ h (sum_torsion_reflects (Y := Unit)).1

end TopologyByExample.HomeoGroups
