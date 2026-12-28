/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMisiurewicz
public import TopologyByExample.Theorems.ShrinkingPreimages
import TopologyByExample.Theorems.LiftedPreimages
import TopologyByExample.Theorems.ComplexDynamics.QuadraticBranchPoints
import TopologyByExample.Theorems.ComplexDynamics.PotentialLifts
import TauCetiPlane.Analysis.Convex.SimplyConnected

/-!
# Uniform shrinking at Misiurewicz parameters

The escape rate of any lifted parametrisation is divided by two at
each step. A parametrisation extending to a point of positive escape
rate has lifts of vanishing oscillation by Montel's theorem. This
bounds the diameters of entire connected inverse images, including
those passing through a critical point of the iterate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

variable {c : ℂ}

/-- Each point of the plane has a neighbourhood with shrinking connected
inverse images under a quadratic with strictly preperiodic critical point. -/
theorem shrinkingPreimages_of_misiurewicz (hc : c ∈ quadraticMisiurewiczSet) (a : ℂ) :
    ∃ V : Set ℂ, IsOpen V ∧ a ∈ V ∧ ShrinkingPreimages (quadraticMap c) V := by
  obtain ⟨U, ho, hu, h0, hpos, ha⟩ := exists_quadratic_lifting_domain hc.1 a
  obtain ⟨r, hr, hru⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (ho.mem_nhds h0)
  have hs := ball_subset_closedBall.trans hru
  refine ⟨quadraticMap a '' ball 0 r, isOpenMap_quadraticMap a _ isOpen_ball,
    ⟨0, mem_ball_self hr, by simp [quadraticMap, MLC.f]⟩,
    shrinkingPreimages_of_lifts ball_subset_closedBall (isCompact_closedBall _ _) Subset.rfl
      ?_ ?_⟩
  · rintro t _ ⟨w, hw, he⟩
    have hh : w ^ 2 = t ^ 2 := add_right_cancel (show w ^ 2 + a = t ^ 2 + a from he)
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hh with rfl | h
    · exact hw
    · simpa [h] using hw
  intro ε hε
  have hP := continuous_quadraticPotential_right c
  have he := eventually_small_lifts_of_potential ho hu.isPreconnected hP
    (isCompact_sublevel_quadraticPotential c) (hP.comp (continuous_quadraticMap a)).continuousOn
    hpos (d := 2) one_lt_two (isCompact_closedBall _ _) hru hε
  filter_upwards [he] with n hn w hw x hx
  obtain ⟨g, hg, hw', hg'⟩ := exists_quadratic_lift ho (hu.isSimplyConnected ⟨_, h0⟩)
    (iterate_ne_zero_of_misiurewicz hc) ha (hs hw) n hx
  refine ⟨g, hg.continuousOn.mono hru, ?_, hw', fun _ ht ↦ hg' _ (hru ht), hn g hg ?_⟩
  · refine ((hg.analyticOnNhd ho).is_constant_or_isOpen hu.isPreconnected).resolve_left
      ?_ _ hs isOpen_ball
    rintro ⟨b, hb⟩
    have hex : ∃ z ∈ U, z ≠ 0 := by
      have h : U ∈ 𝓝[≠] (0 : ℂ) := mem_nhdsWithin_of_mem_nhds (ho.mem_nhds h0)
      exact (Filter.Eventually.and h self_mem_nhdsWithin).exists
    obtain ⟨z, hz, hnz⟩ := hex
    have hq : quadraticMap a z = a := by
      rw [← hg' z hz, hb z hz, ← hb 0 h0, hg' 0 h0]
      simp [quadraticMap, MLC.f]
    exact hnz (by simpa [quadraticMap, MLC.f] using hq)
  · intro t ht
    change quadraticPotential c (quadraticMap a t) = _
    rw [← hg' t ht, quadraticPotential_iterate]

/-- The shrinking can be made uniform over any compact target. -/
theorem exists_shrinkingPreimagesOn_of_misiurewicz (hc : c ∈ quadraticMisiurewiczSet)
    {K : Set ℂ} (hk : IsCompact K) :
    ∃ r > 0, ShrinkingPreimagesOn (quadraticMap c) K r :=
  exists_shrinkingPreimagesOn hk fun a _ ↦ shrinkingPreimages_of_misiurewicz hc a

end TopologyByExample
