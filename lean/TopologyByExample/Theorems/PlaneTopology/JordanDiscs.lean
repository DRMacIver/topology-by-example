/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanComponents
import TauCetiPlane.Analysis.Complex.Conformal.Jordan.Schoenflies
import TauCetiPlane.Analysis.Complex.PlaneSeparation.Inside

/-!
# Ambient coordinates for Jordan discs

An interior point of a compactum with Jordan boundary can be put
at the centre of the unit disc. The same construction applies to
individual components of the interior of a full locally connected
compactum. In a bounded complementary domain of an arbitrary locally
connected compactum we get a surrounding circle in the compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TauCeti

namespace TopologyByExample

variable {K : Set ℂ} {x : ℂ}

/-- Simultaneous coordinates for a Jordan disc, its interior, its
boundary and any marked point in its interior. -/
theorem exists_homeomorph_image_closedBall_of_isJordanCurve
    (hk : IsCompact K) (hj : IsJordanCurve (frontier K)) (hx : x ∈ interior K) :
    ∃ e : ℂ ≃ₜ ℂ, e 0 = x ∧ e '' sphere 0 1 = frontier K ∧
      e '' ball 0 1 = interior K ∧ e '' closedBall 0 1 = K := by
  have he := hj.filledHull_frontier_eq hk ⟨x, hx⟩
  have h : filledHull (frontier K) \ frontier K = interior K := by
    rw [he, self_sdiff_frontier]
  simpa only [he, self_sdiff_frontier] using hj.exists_homeomorph_image_sphere_of_mem (show
    x ∈ filledHull (frontier K) \ frontier K by rwa [h])

/-- A marked interior component is an ambient open disc, with the
same coordinate change taking the closed disc to its closure. -/
theorem exists_homeomorph_image_ball_component_interior (hk : IsCompact K)
    (hu : IsPreconnected Kᶜ) [LocallyConnectedSpace K] (hx : x ∈ interior K) :
    let U := connectedComponentIn (interior K) x
    ∃ e : ℂ ≃ₜ ℂ, e 0 = x ∧ e '' sphere 0 1 = frontier U ∧
      e '' ball 0 1 = U ∧ e '' closedBall 0 1 = closure U := by
  obtain ⟨hj, he, hi⟩ := jordan_component_interior hk hu hx
  have hm := mem_connectedComponentIn hx
  rw [hi] at hm
  obtain ⟨e, h₀, hs, hb, hc⟩ := hj.exists_homeomorph_image_sphere_of_mem hm
  exact ⟨e, h₀, hs, hb.trans hi.symm, hc.trans he.symm⟩

/-- A point of a bounded complementary domain can be surrounded by a
Jordan curve in the compactum. We obtain ambient coordinates centred
at this point. -/
theorem exists_homeomorph_image_sphere_subset_of_mem_filledHull
    (hk : IsCompact K) [LocallyConnectedSpace K] (hx : x ∈ filledHull K \ K) :
    ∃ e : ℂ ≃ₜ ℂ, e 0 = x ∧ e '' sphere 0 1 ⊆ K := by
  let U := connectedComponentIn Kᶜ x
  let H := filledHull (closure U)
  have hu : IsOpen U := hk.isClosed.isOpen_compl.connectedComponentIn
  have hux : x ∈ U := mem_connectedComponentIn hx.2
  have hb : Bornology.IsBounded U := mem_filledHull_iff.mp hx.1
  have hH : IsCompact H := Metric.isCompact_of_isClosed_isBounded
    isClosed_closure.isClosed_filledHull (isBounded_filledHull.mpr hb.closure)
  have hb' := hk.isBounded.subset hk.isClosed.frontier_subset
  have := locallyConnectedSpace_frontier_connectedComponentIn_compl_of_bounded_frontier
    hk.isClosed hb' x
  have hJ := isJordanCurve_frontier_filled_closure hu
    ⟨⟨x, hux⟩, isPreconnected_connectedComponentIn⟩ hb
  have hix : x ∈ interior H := interior_maximal (subset_closure.trans subset_filledHull) hu hux
  obtain ⟨e, h₀, hs, _, _⟩ :=
    exists_homeomorph_image_closedBall_of_isJordanCurve hH hJ hix
  refine ⟨e, h₀, hs.subset.trans ((frontier_filledHull_subset_frontier
    isClosed_closure).trans (frontier_closure_subset.trans ?_))⟩
  simpa only [compl_compl] using
    frontier_connectedComponentIn_subset_compl hk.isClosed.isOpen_compl x

end TopologyByExample
