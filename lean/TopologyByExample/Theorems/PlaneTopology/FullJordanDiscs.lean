/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanDiscs
public import TopologyByExample.Theorems.PlaneTopology.PlanarCuts
import TopologyByExample.Theorems.CutPoints
import TauCetiPlane.Analysis.Normed.Module.Ball.Exterior
import TauCetiPlane.Analysis.Complex.PlaneSeparation.JordanCurve
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Recognising Jordan discs intrinsically

For a full nondegenerate planar continuum, being homeomorphic to
the closed disc is equivalent to having a Jordan curve as frontier.
The converse uses only local connectedness and absence of cut points
on the given copy of the disc. The resulting ambient homeomorphism
can send the origin to any prescribed interior point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti Metric

namespace TopologyByExample

variable {K : Set ℂ}

/-- A closed disc in the plane has no cut point. -/
theorem not_hasCutPoint_closedBall_complex (z : ℂ) {r : ℝ} (hr : 0 < r) :
    ¬HasCutPoint (closedBall z r) := by
  have := (convex_closedBall z r).locallyPathConnectedSpace
  have hs : IsJordanCurve (sphere z r) := isJordanCurve_sphere z hr
  have hc := (isConnected_closedBall (x := z) hr.le).isPreconnected
  have hu := (isPathConnected_compl_closedBall
    (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) z r).isConnected.isPreconnected
  have hn : (closedBall z r).Nontrivial := by
    refine ⟨z, mem_closedBall_self hr.le, z + r, ?_, ?_⟩
    · simp [mem_closedBall, dist_eq_norm, Real.norm_of_nonneg hr.le]
    · simpa using hr.ne'
  intro h
  exact (hasCutPoint_iff_not_isJordanCurve_frontier (isCompact_closedBall z r) hc hu hn).mp h
    (by rwa [frontier_closedBall _ hr.ne'])

/-- In a nontrivial full plane continuum, the Jordan property of the
frontier is equivalent to the intrinsic closed-disc condition. -/
theorem isJordanCurve_frontier_iff_homeomorph_closedBall (hk : IsCompact K)
    (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ) (hn : K.Nontrivial) :
    IsJordanCurve (frontier K) ↔ Nonempty (K ≃ₜ closedBall (0 : ℂ) 1) := by
  constructor
  · intro hj
    have hi : (interior K).Nonempty := by
      by_contra! he
      rw [hk.isClosed.frontier_eq, he, sdiff_empty] at hj
      exact hj.not_isPreconnected_compl hu
    obtain ⟨x, hx⟩ := hi
    obtain ⟨e, -, -, -, h⟩ := exists_homeomorph_image_closedBall_of_isJordanCurve hk hj hx
    exact ⟨((e.image _).trans (_root_.Homeomorph.setCongr h)).symm⟩
  · rintro ⟨e⟩
    have := (convex_closedBall (0 : ℂ) 1).locallyPathConnectedSpace
    have := e.isOpenEmbedding.locallyConnectedSpace
    exact of_not_not fun h ↦ not_hasCutPoint_closedBall_complex 0 zero_lt_one
      ((Homeomorph.hasCutPoint_iff e).mp
        ((hasCutPoint_iff_not_isJordanCurve_frontier hk hc hu hn).mpr h))

end TopologyByExample
