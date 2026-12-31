/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Three.Taper
public import TopologyByExample.Theorems.FixedPointCancellation.Install
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Changing a source to a saddle with a prescribed axis

Taper a change in the transverse plane along the axis. At a fixed
point the axial coordinate must vanish, so only the central plane
needs a fixed point calculation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- Change a doubling germ into a saddle by a supported postcomposition,
preserving the axis pointwise and introducing no new fixed points. -/
theorem source_saddle {r : ℝ} (hr : 0 < r)
    (h : Installs ((2 : ℝ) • (LinearMap.id : E →ₗ[ℝ] E)) ((1 / 2 : ℝ) • LinearMap.id)) :
    ∃ J ∈ Isotopy.supportedIn (closedBall (0 : ℝ × E) r),
      (∀ t s, J.map t (s, 0) = (s, 0)) ∧
      (∀ p, J.map 1 ((2 : ℝ) • p) = p → p = 0) ∧
      ∀ᶠ p in 𝓝 0, J.map 1 ((2 : ℝ) • p) = (2 * p.1, (1 / 2 : ℝ) • p.2) := by
  obtain ⟨k, hk, he, hf⟩ := h r hr
  change ∀ᶠ y in 𝓝 (0 : E), (2 : ℝ) • k y = (1 / 2 : ℝ) • y at he
  change ∀ y, (2 : ℝ) • k y = y → y = 0 at hf
  have hn : (2 : ℝ) ≠ 0 := by norm_num
  have h₀ : k 0 = 0 :=
    (smul_eq_zero_iff_right hn).mp (he.self_of_nhds.trans (smul_zero _))
  obtain ⟨J, hj, ha, h₁, h₂⟩ := transverse_taper hr hk h₀
  refine ⟨J, hj, ha, fun p hp ↦ ?_, ?_⟩
  · obtain ⟨s, y⟩ := p
    have hs := (h₁ _).symm.trans (congrArg Prod.fst hp)
    change 2 * s = s at hs
    have hz : s = 0 := by linarith
    subst s
    change J.map 1 ((2 : ℝ) * 0, (2 : ℝ) • y) = (0, y) at hp
    rw [mul_zero, h₂.self_of_nhds] at hp
    have hy : k ((2 : ℝ) • y) = y := congrArg Prod.snd hp
    exact Prod.ext rfl ((smul_eq_zero_iff_right hn).mp
      (hf _ (congrArg ((2 : ℝ) • ·) hy)))
  have a : Tendsto (fun p : ℝ × E ↦ 2 * p.1) (𝓝 0) (𝓝 0) := by
    have hc : Continuous (fun p : ℝ × E ↦ 2 * p.1) := continuous_const.mul continuous_fst
    simpa using hc.tendsto 0
  have b : Tendsto (fun p : ℝ × E ↦ (2 : ℝ) • p.2) (𝓝 0) (𝓝 0) := by
    have hc : Continuous (fun p : ℝ × E ↦ (2 : ℝ) • p.2) := continuous_const.smul continuous_snd
    simpa using hc.tendsto 0
  filter_upwards [a.eventually h₂, b.eventually he] with p hp hy
  refine (hp _).trans (Prod.ext rfl ?_)
  exact (smul_right_inj hn).mp (hy.trans (smul_comm _ _ _))

assert_standard_axioms source_saddle

end TopologyByExample.FixedPointIndex.Cancellation.Three
