/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Three.Forward.Axial
public import TopologyByExample.Theorems.FixedPointCancellation.Three.Forward.Pair
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Forward motion in an arbitrarily thin tube

Compose the axis-fixing changes of transverse scale with the
longitudinal shift. The result has genuine radial germs at both ends.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open DirectionalCancellation

/-- Realize the advancing interval map with radial end germs in a tube. -/
theorem forward_tube (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
    {R : ℝ} (hr : 0 < R) (hr' : R < 1) :
    ∃ T ∈ Isotopy.supportedIn (tube E R), (∀ t, T.map t (0, 0) = (0, 0)) ∧
      (∀ t, T.map t (1, 0) = (1, 0)) ∧
      (∀ᶠ p in 𝓝 0, T.map 1 p = (2 : ℝ) • p) ∧
      (∀ᶠ p in 𝓝 (1, 0), T.map 1 p = (1, 0) + (1 / 2 : ℝ) • (p - (1, 0))) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∃ u ∈ Icc (0 : ℝ) 1,
        T.map 1 (s, 0) = (u, 0) ∧ (s ∈ Ioo (0 : ℝ) 1 → s < u) := by
  obtain ⟨H, hh, ha, h₀, h₁⟩ := transverse_ends E hr hr'
  obtain ⟨A, hA, a₀, a₁, h⟩ := advance_axis E hr
  have he (s : ℝ) : ∀ᶠ p in 𝓝 (s, 0),
      A.map 1 (H.map 1 p) = (advance R (H.map 1 p).1, (H.map 1 p).2) := by
    have ht : Tendsto (fun p ↦ (H.map 1 p).2) (𝓝 (s, 0)) (𝓝 0) := by
      have hc : Continuous (fun p ↦ (H.map 1 p).2) := (H.map 1).continuous.snd
      simpa only [ha] using hc.tendsto (s, 0)
    exact (ht.eventually h).mono fun p hp ↦ hp _
  refine ⟨H.trans A, Isotopy.trans_mem_supportedIn hh hA,
    fun t ↦ (congrArg (A.map t) (ha t 0)).trans (a₀ t),
    fun t ↦ (congrArg (A.map t) (ha t 1)).trans (a₁ t), ?_, ?_, ?_⟩
  · have ht := (continuous_fst (X := ℝ) (Y := E)).tendsto (0, 0)
    filter_upwards [he 0, h₀, ht.eventually (advance_start hr)] with p hp hq hu
    exact hp.trans (by rw [hq, hu]; rfl)
  · have ht := (continuous_fst (X := ℝ) (Y := E)).tendsto (1, 0)
    filter_upwards [he 1, h₁, ht.eventually (advance_finish hr)] with p hp hq hu
    refine hp.trans ?_
    rw [hq]
    refine Prod.ext ?_ ?_
    · change advance R p.1 = 1 + 1 / 2 * (p.1 - 1)
      rw [hu]
      linarith
    change (1 / 2 : ℝ) • p.2 = 0 + (1 / 2 : ℝ) • (p.2 - 0)
    rw [sub_zero, zero_add]
  intro s hs
  have hl : advance R 0 = 0 := by simpa using (advance_start hr).self_of_nhds
  have hu : advance R 1 = 1 := by norm_num [(advance_finish hr).self_of_nhds]
  exact ⟨advance R s, ⟨hl.symm.trans_le ((advance_strict R).monotone hs.1),
    ((advance_strict R).monotone hs.2).trans_eq hu⟩,
    (congrArg (A.map 1) (ha 1 s)).trans (h.self_of_nhds s), advance_lt R⟩

assert_standard_axioms forward_tube

end TopologyByExample.FixedPointIndex.Cancellation.Three
