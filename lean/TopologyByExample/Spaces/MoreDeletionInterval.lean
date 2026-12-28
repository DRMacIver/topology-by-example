/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionSymmetry
public import TopologyByExample.Spaces.DeletionDispersion
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Spaces.IntervalStabilizer
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Symmetry of the countable-deletion interval

The interval retains its self-homeomorphisms, its fixed point
property and the distinction between interior points and endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open scoped unitInterval

namespace Interval

theorem fixed : FixedPointProperty (CountableDeletion I) :=
  fixed_point (uncountable_open interval_crowded) PolishSpaces.unitInterval_fixedPointProperty

theorem not_homogeneous : ¬ HomogeneousSpace (CountableDeletion I) :=
  CountableDeletion.not_homogeneous (uncountable_open interval_crowded)
    PolishSpaces.unitInterval_not_homogeneous

theorem finite_orbits : FinitelyManyOrbitsSpace (CountableDeletion I) :=
  CountableDeletion.finite_orbits HomeoGroups.unitInterval_finitelyManyOrbits

theorem stabilizers (x : CountableDeletion I) :
    ∃ e : CountableDeletion I ≃ₜ CountableDeletion I,
      e x = x ∧ e ≠ Homeomorph.refl (CountableDeletion I) :=
  CountableDeletion.stabilizers unitInterval_nontrivial_stabilizer x

theorem uncountable_group : ¬ CountableHomeomorphismGroup (CountableDeletion I) :=
  not_countable_homeo HomeoGroups.unitInterval_not_countableHomeo

theorem not_abelian : ¬ AbelianHomeomorphismGroup (CountableDeletion I) :=
  CountableDeletion.not_abelian HomeoGroups.unitInterval_not_abelian

theorem not_torsion : ¬ TorsionHomeomorphismGroup (CountableDeletion I) :=
  CountableDeletion.not_torsion HomeoGroups.unitInterval_not_torsion

/-- Removing an interior point disconnects the ordinary interval, and so
also the refinement. -/
theorem has_cut : HasCutPoint (CountableDeletion I) := by
  have : PreconnectedSpace (CountableDeletion I) := preconnectedSpace_iff_univ.mpr
    (preconnected_subset (X := I) isPreconnected_univ)
  obtain ⟨p, hp, hq⟩ := exists_between (show (0 : I) < 1 from zero_lt_one)
  refine ⟨mk p, fun h ↦ BookOrderTopology.not_isPreconnected_punctured hp hq ?_⟩
  have he : out '' ({mk p}ᶜ : Set (CountableDeletion I)) = {p}ᶜ := by
    ext x
    exact ⟨by rintro ⟨y, hy, rfl⟩; exact hy, fun hx ↦ ⟨mk x, hx, rfl⟩⟩
  rw [← he]
  exact h.image out continuousOut.continuousOn

/-- Removing an endpoint leaves the refinement connected. -/
theorem not_cut : ¬ CutPointSpace (CountableDeletion I) := by
  intro h
  apply h.cut (mk 0)
  have he : ({(0 : I)}ᶜ : Set I) = Ioi 0 := by
    ext x
    exact ⟨fun hx ↦ lt_of_le_of_ne x.property.1 (fun he ↦ hx (Subtype.ext he.symm)),
      fun hx ↦ ne_of_gt hx⟩
  exact preconnected_subset (X := I) (S := {(0 : I)}ᶜ) (he.symm ▸ isPreconnected_Ioi)

end Interval

end TopologyByExample.CountableDeletion
