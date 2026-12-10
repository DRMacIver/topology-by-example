/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleMap
public import Mathlib.Geometry.Euclidean.Inversion.Basic
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.MeasureTheory.Integral.CircleIntegral

/-!
# Paths around countably many omitted plane points

A ball and the exterior of its boundary circle remain path connected after a countable set is
removed. All but countably many rays from a fixed center miss the deleted points away from
that center.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Function Topology Complex Real EuclideanGeometry

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- A disk with countably many points removed is path connected. -/
theorem countable_ball_paths {S : Set ℂ} (hS : Sᶜ.Countable) (c : ℂ) {r : ℝ} (hr : 0 < r) :
    IsPathConnected (ball c r ∩ S) := by
  let h := OpenPartialHomeomorph.univBall c r
  have src : h.source = univ := OpenPartialHomeomorph.univBall_source ..
  have tgt : h.target = ball c r := OpenPartialHomeomorph.univBall_target c hr
  have hi : Injective h := injOn_univ.mp (src ▸ h.injOn)
  have hc : (h ⁻¹' S)ᶜ.Countable := hS.preimage hi
  have rank : 1 < Module.rank ℝ ℂ := by
    rw [Complex.rank_real_complex]
    exact Nat.one_lt_ofNat
  have hp := hc.isPathConnected_compl_of_one_lt_rank rank
  rw [compl_compl] at hp
  convert hp.image (OpenPartialHomeomorph.continuous_univBall c r) using 1
  change ball c r ∩ S = h '' (h ⁻¹' S)
  ext z
  constructor
  · rintro ⟨hz, hs⟩
    have he := h.right_inv (tgt.symm ▸ hz)
    exact ⟨h.symm z, (by simpa only [mem_preimage, he] using hs), he⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨tgt ▸ h.map_source (src.symm ▸ mem_univ a), ha⟩

/-- Outside a circle, deleting countably many points preserves path connectivity. -/
theorem countable_exterior_paths {S : Set ℂ} (hS : Sᶜ.Countable) (c : ℂ) {r : ℝ} (hr : 0 < r) :
    IsPathConnected ({z : ℂ | r < dist z c} ∩ S) := by
  let f := inversion c r
  let T := (f ⁻¹' S) \ {c}
  have hT : Tᶜ.Countable := by
    rw [show Tᶜ = (f ⁻¹' Sᶜ) ∪ {c} by ext z; simp [T]; tauto]
    exact (hS.preimage (inversion_injective c hr.ne')).union (countable_singleton _)
  have hc : ContinuousOn f (ball c r ∩ T) :=
    continuousOn_const.inversion continuousOn_const continuousOn_id fun z hz => hz.2.2
  have flip {z : ℂ} (hz : z ≠ c) :
      (r < dist (f z) c ↔ dist z c < r) := by
    rw [dist_inversion_center, lt_div_iff₀ (dist_pos.mpr hz)]
    rw [sq, mul_lt_mul_iff_right₀ hr]
  convert (countable_ball_paths hT c hr).image' hc using 1
  ext z
  constructor
  · rintro ⟨hz, hzs⟩
    have hn : z ≠ c := dist_pos.mp (hr.trans hz)
    have hn' : f z ≠ c := (inversion_eq_center hr.ne').not.mpr hn
    have hff : f (f z) = z := inversion_inversion c hr.ne' z
    refine ⟨f z, ⟨(flip hn').mp (by rwa [hff]), ?_, hn'⟩, hff⟩
    simpa only [mem_preimage, hff] using hzs
  · rintro ⟨a, ⟨ha, hs, hn⟩, rfl⟩
    exact ⟨(flip hn).mpr ha, hs⟩

/-- Every real interval of directions contains a ray avoiding the omitted set, apart from
its center. -/
theorem exists_safe_angle {S : Set ℂ} (hS : Sᶜ.Countable) (c : ℂ) {a b : ℝ} (hab : a < b) :
    ∃ θ ∈ Ioo a b, ∀ s : ℝ, 0 < s → circleMap c s θ ∈ S := by
  let dir (z : ℂ) := (‖z - c‖ : ℂ)⁻¹ * (z - c)
  let A := circleMap 0 1 ⁻¹' (dir '' Sᶜ)
  have hA : A.Countable := (hS.image dir).preimage_circleMap 0 one_ne_zero
  obtain ⟨θ, hsafe, hθ⟩ := (hA.dense_compl ℝ).exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr hab)
  refine ⟨θ, hθ, fun s hs => ?_⟩
  by_contra hf
  apply hsafe
  refine ⟨circleMap c s θ, hf, ?_⟩
  dsimp only [dir]
  rw [circleMap_sub_center, norm_circleMap_zero, abs_of_pos hs]
  simp [circleMap_zero, hs.ne']

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
