/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierExteriorMap
public import TopologyByExample.Theorems.PlaneTopology.FrontierHole
import TopologyByExample.Theorems.PlaneTopology.FrontierRadial
public import TauCetiPlane.Analysis.Complex.Conformal.RiemannMapping.Normalization
import TauCetiPlane.Analysis.Complex.Conformal.Inverse.Function
import TauCetiPlane.Analysis.Complex.Conformal.SimplyConnected

/-!
# Mapping the exterior of the unit disc

The complement of a nondegenerate full planar continuum admits a conformal
parametrisation by the exterior of the closed unit disc fixing infinity. We
invert the complement at an arbitrary point of the continuum and use the
pointed Riemann mapping theorem. A compact-component argument ensures that
the inverted domain has no holes even if the chosen point is a cut point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti

namespace TopologyByExample

/-- A conformal parametrisation from the unit disc sending the origin to a
specified point of a simply connected proper domain. -/
theorem exists_pointed_ball_uniformization {Ω : Set ℂ} {q : ℂ}
    (ho : IsOpen Ω) (hs : IsSimplyConnected Ω) (hΩ : Ω ≠ univ) (hq : q ∈ Ω) :
    ∃ f : ℂ → ℂ, DifferentiableOn ℂ f (ball 0 1) ∧ BijOn f (ball 0 1) Ω ∧ f 0 = q := by
  obtain ⟨g, hg⟩ := exists_isNormalizedRiemannMapOn ho hs hΩ hq
  refine ⟨Function.invFunOn g Ω, ?_, hg.bijOn.symm hg.bijOn.invOn_invFunOn.symm, ?_⟩
  · rw [← hg.image_eq]
    exact DifferentiableOn.invFunOn hg.differentiableOn ho hg.injOn
  · rw [← hg.map_base]
    exact hg.injOn.leftInvOn_invFunOn hq

variable {K : Set ℂ}

/-- The complement of a full continuum becomes simply connected on
including infinity and expressing the result in inverted coordinates. -/
theorem isSimplyConnected_insert_zero_image_inv_sub_compl
    (hK : IsCompact K) (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ)
    {q : ℂ} (hq : q ∈ K) :
    IsSimplyConnected (insert 0 ((fun z : ℂ ↦ (z - q)⁻¹) '' Kᶜ)) := by
  have hb : ¬ IsBounded Kᶜ := fun h ↦
    NormedSpace.unbounded_univ ℝ ℂ (by rw [← union_compl_self K]; exact hK.isBounded.union h)
  exact isSimplyConnected_of_filledHull_subset
    (isOpen_insert_zero_image_inv_sub hK.isClosed.isOpen_compl
      (by rw [compl_compl]; exact hK.isBounded))
    (isConnected_insert_zero_image_inv_sub hu hb (not_not.mpr hq))
    (filledHull_insert_zero_image_inv_sub_compl_subset hK hc hq)

/-- Riemann mapping for the exterior of a nondegenerate full continuum. The
parametrisation is bijective and sends infinity to infinity. -/
theorem exists_exterior_uniformization
    (hK : IsCompact K) (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ)
    (hn : K.Nontrivial) :
    ∃ φ : ℂ → ℂ, DifferentiableOn ℂ φ {z | 1 < ‖z‖} ∧ BijOn φ {z | 1 < ‖z‖} Kᶜ ∧
      Tendsto φ (cobounded ℂ) (cobounded ℂ) := by
  obtain ⟨q, hq, b, hb, hqb⟩ := hn
  let V := insert 0 ((fun z : ℂ ↦ (z - q)⁻¹) '' Kᶜ)
  have ho : IsOpen V := isOpen_insert_zero_image_inv_sub hK.isClosed.isOpen_compl
    (by rw [compl_compl]; exact hK.isBounded)
  have hV : V ≠ univ := by
    have hne : Vᶜ.Nonempty := by
      unfold V
      rw [compl_insert_zero_image_inv_sub, compl_compl]
      exact Set.Nonempty.image _ ⟨b, hb, hqb.symm⟩
    exact Set.nonempty_compl.mp hne
  obtain ⟨f, hd, hbij, h0⟩ := exists_pointed_ball_uniformization ho
    (isSimplyConnected_insert_zero_image_inv_sub_compl hK hc hu hq) hV (mem_insert _ _)
  rw [setOf_one_lt_norm_eq_compl_closedBall]
  exact ⟨_, exterior_uniformization_of_pointed_ball_map hd hbij h0 (not_not.mpr hq)⟩

end TopologyByExample
