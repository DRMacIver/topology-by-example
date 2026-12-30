/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Chains
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith

/-!
# Uniform movement to a slightly smaller thickening

A finite net reduces all pairs to finitely many path choices. Compactness
of each path image gives the uniform margin required at the frontier.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {a r t : ℝ} {x y p q : ℂ}

private theorem shrink_path (hk : K.Nonempty) (ht : 0 < t)
    (h : JoinedIn (thickening t K ∩ ball p a) x y) :
    ∃ r < t, t / 2 < r ∧ JoinedIn (thickening r K ∩ ball p a) x y := by
  obtain ⟨γ, hγ⟩ := h
  obtain ⟨u, -, hu⟩ := isCompact_univ.exists_isMaxOn univ_nonempty
    ((continuous_infDist_pt K).comp γ.continuous).continuousOn
  have hl : max (t / 2) (infDist (γ u) K) < t :=
    max_lt (by linarith) ((mem_thickening_iff_infDist_lt hk).mp (hγ u).1)
  obtain ⟨r, hr, hr'⟩ := exists_between hl
  refine ⟨r, hr', (max_lt_iff.mp hr).1, γ, fun v ↦ ⟨?_, (hγ v).2⟩⟩
  exact (mem_thickening_iff_infDist_lt hk).mpr
    (lt_of_le_of_lt (hu (mem_univ v)) (max_lt_iff.mp hr).2)

private theorem shrink_finite (hk : K.Nonempty) (ht : 0 < t) (a : ℝ)
    (F : Finset (ℂ × ℂ)) :
    ∃ r < t, t / 2 < r ∧ ∀ z ∈ F,
      JoinedIn (thickening t K ∩ ball z.1 a) z.1 z.2 →
      JoinedIn (thickening r K ∩ ball z.1 a) z.1 z.2 := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    exact ⟨3 * t / 4, by linarith, by linarith,
      fun _ hz ↦ (Finset.notMem_empty _ hz).elim⟩
  | @insert z F _ ih =>
    obtain ⟨r, hr, hr', h⟩ := ih
    by_cases hz : JoinedIn (thickening t K ∩ ball z.1 a) z.1 z.2
    · obtain ⟨s, hs, _, hj⟩ := shrink_path hk ht hz
      refine ⟨max r s, max_lt hr hs, hr'.trans_le (le_max_left _ _), ?_⟩
      intro w hw hw'
      rcases Finset.mem_insert.mp hw with rfl | hmem
      · exact hj.mono fun _ hu ↦ ⟨thickening_mono (le_max_right _ _) K hu.1, hu.2⟩
      · exact (h _ hmem hw').mono fun _ hu ↦ ⟨thickening_mono (le_max_left _ _) K hu.1, hu.2⟩
    · refine ⟨r, hr, hr', ?_⟩
      intro w hw hw'
      rcases Finset.mem_insert.mp hw with rfl | hmem
      · exact (hz hw').elim
      · exact h _ hmem hw'

private theorem join_thickening (hx : x ∈ K) (hy : y ∈ K)
    (hx' : dist x p < a) (hy' : dist y p < a) (hd : dist x y < 2 * r) :
    JoinedIn (thickening r K ∩ ball p a) x y :=
  join_balls (mem_ball.mpr hx') (mem_ball.mpr hy')
    (fun _ h ↦ mem_thickening_iff.mpr ⟨_, hx, mem_ball.mp h⟩)
    (fun _ h ↦ mem_thickening_iff.mpr ⟨_, hy, mem_ball.mp h⟩) hd

/-- All pairs less than twice the given scale apart can simultaneously
be joined inside one smaller thickening, with bounded excursions. -/
theorem stable_thickening (hk : IsCompact K) (hn : K.Nonempty) (ht : 0 < t)
    (ha : 8 * t ≤ a) :
    ∃ r < t, 0 < r ∧ ∀ p ∈ K, ∀ q ∈ K, dist p q < 2 * t →
      JoinedIn (thickening r K ∩ ball p a) p q := by
  classical
  obtain ⟨S, hs, hfin, hcover⟩ := hk.finite_cover_balls (show 0 < t / 4 by linarith)
  obtain ⟨r, hr, hr', h⟩ := shrink_finite hn ht (a / 2)
    (hfin.prod hfin).toFinset
  refine ⟨r, hr, by linarith, ?_⟩
  intro p hp q hq hd
  obtain ⟨x, hx, hpx⟩ := mem_iUnion₂.mp (hcover hp)
  obtain ⟨y, hy, hqy⟩ := mem_iUnion₂.mp (hcover hq)
  replace hpx := mem_ball.mp hpx
  replace hqy := mem_ball.mp hqy
  have h₀ : dist x x < a / 2 := by rw [dist_self]; linarith
  have h₁ : dist p x < a / 2 := by linarith
  have h₂ : dist q x < a / 2 := by linarith [dist_triangle_left q x p]
  have h₃ : dist y x < a / 2 := by linarith [dist_triangle4 x p q y, dist_comm y x, dist_comm x p]
  have h₄ : dist x p < 2 * r := by rw [dist_comm]; linarith
  have h₅ : dist q y < 2 * r := by linarith
  have hl := join_thickening (hs hx) hp h₀ h₁ h₄
  have hu := join_thickening hq (hs hy) h₂ h₃ h₅
  have hxt : JoinedIn (thickening t K ∩ ball x (a / 2)) x y :=
    ((join_thickening (hs hx) hp h₀ h₁ (r := t) (by linarith)).trans
      (join_thickening hp hq h₁ h₂ hd)).trans
        (join_thickening hq (hs hy) h₂ h₃ (by linarith))
  have hxy := h (x, y) ((hfin.prod hfin).mem_toFinset.mpr ⟨hx, hy⟩) hxt
  refine ((hl.symm.trans hxy).trans hu.symm).mono ?_
  intro z hz
  exact ⟨hz.1, mem_ball.mpr (by
    linarith [mem_ball.mp hz.2, dist_triangle_right z p x])⟩

end TopologyByExample.PlanarLipschitz
