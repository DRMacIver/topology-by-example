/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanDiscs
public import TopologyByExample.Theorems.SphereRetractions
import TopologyByExample.Theorems.PlaneTopology.MonotoneDomains
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Filling Jordan curves in arbitrary plane sets

A set contains the filled hull of each of its Jordan curves exactly when
it contains the filled hull of each of its locally connected compact subsets.
Failure gives an actual circle retract, even if the set itself has no
compactness or local connectedness properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Bornology TauCeti

namespace TopologyByExample

/-- Every Jordan curve in a plane set encloses only points of the set. -/
def FillsJordanCurves (S : Set ℂ) : Prop :=
  ∀ ⦃J : Set ℂ⦄, IsJordanCurve J → J ⊆ S → filledHull J ⊆ S

variable {S K : Set ℂ}

/-- Absence of bounded complementary components suffices. -/
theorem fillsJordanCurves_of_filledHull_subset (hs : filledHull S ⊆ S) :
    FillsJordanCurves S :=
  fun _ _ h ↦ (filledHull_mono h).trans hs

/-- Every bounded plane set with connected complement fills its Jordan curves. -/
theorem fillsJordanCurves_of_isPreconnected_compl (hb : IsBounded S)
    (hu : IsPreconnected Sᶜ) : FillsJordanCurves S :=
  fillsJordanCurves_of_filledHull_subset (filledHull_eq_of_isPreconnected_compl hb hu).le

/-- The centre of a Jordan disc in ambient coordinates belongs to the
filled hull of its boundary. -/
theorem homeomorph_zero_mem_filledHull (e : ℂ ≃ₜ ℂ) :
    e 0 ∈ filledHull (e '' sphere 0 1) := by
  have hb := ((isCompact_closedBall (0 : ℂ) 1).image e.continuous).isBounded
  refine subset_filledHull_of_frontier_subset hb ?_
    (mem_image_of_mem _ (mem_closedBall_self zero_le_one))
  rw [← e.image_frontier, frontier_closedBall _ one_ne_zero]

/-- It suffices to test for a missing centre in ambient coordinates. -/
theorem fillsJordanCurves_iff_homeomorph :
    FillsJordanCurves S ↔ ∀ e : ℂ ≃ₜ ℂ, e '' sphere 0 1 ⊆ S → e 0 ∈ S := by
  constructor
  · intro h e he
    exact h ((isJordanCurve_sphere 0 one_pos).image_homeomorph e) he
      (homeomorph_zero_mem_filledHull e)
  intro h J hj hs x hx
  by_contra hn
  have := hj.locallyConnectedSpace
  obtain ⟨e, he, hsub⟩ := exists_homeomorph_image_sphere_subset_of_mem_filledHull
    hj.isCompact ⟨hx, fun hy ↦ hn (hs hy)⟩
  exact hn (he ▸ h e (hsub.trans hs))

/-- If a bounded complementary domain of a locally connected compact subset
contains a missing point, the subset already contains a Jordan curve around it. -/
theorem FillsJordanCurves.filledHull_subset (h : FillsJordanCurves S)
    (hk : IsCompact K) [LocallyConnectedSpace K] (hs : K ⊆ S) : filledHull K ⊆ S := by
  intro x hx
  by_contra hn
  obtain ⟨e, he, hsub⟩ := exists_homeomorph_image_sphere_subset_of_mem_filledHull
    hk ⟨hx, fun hy ↦ hn (hs hy)⟩
  exact hn (he ▸ fillsJordanCurves_iff_homeomorph.mp h e (hsub.trans hs))

/-- In a locally connected plane compactum the Jordan curve test detects
all bounded complementary components. -/
theorem fillsJordanCurves_iff_isPreconnected_compl (hk : IsCompact K) [LocallyConnectedSpace K] :
    FillsJordanCurves K ↔ IsPreconnected Kᶜ := by
  refine ⟨fun h ↦ ?_, fillsJordanCurves_of_isPreconnected_compl hk.isBounded⟩
  have he := Subset.antisymm (h.filledHull_subset hk Subset.rfl) subset_filledHull
  simpa only [he] using (isConnected_compl_filledHull (E := ℂ) (by simp)
    hk.isBounded).isPreconnected

/-- A missing point enclosed by a Jordan curve gives a circle retract. -/
theorem exists_sphere_retraction_of_not_fillsJordanCurves (h : ¬FillsJordanCurves S) :
    ∃ r : C(S, sphere (0 : ℂ) 1), ∃ i : C(sphere (0 : ℂ) 1, S), ∀ z, r (i z) = z := by
  rw [fillsJordanCurves_iff_homeomorph] at h
  push Not at h
  obtain ⟨e, he, hn⟩ := h
  obtain ⟨r, i, _, hr⟩ := exists_retraction_sphere_of_image e he hn
  exact ⟨r, i, hr⟩

/-- The fixed point property in a plane set forces every Jordan disc
to be filled. -/
theorem fillsJordanCurves_of_fixedPointProperty [FixedPointProperty S] :
    FillsJordanCurves S := by
  by_contra h
  obtain ⟨r, i, hi⟩ := exists_sphere_retraction_of_not_fillsJordanCurves h
  exact not_fixedPointProperty_unit_sphere ℂ (FixedPointProperty.of_retraction r i hi)

end TopologyByExample
