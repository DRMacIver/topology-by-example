/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Regular
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Tactic.Linarith

/-!
# Local changes of a linear germ

A change installs a new formula on a neighbourhood without adding
a fixed point in the intervening region. Two changes compose by
putting the second inside the first neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The germ B can be obtained from A in arbitrarily small balls by
precomposition without introducing any nonzero fixed point. -/
def Installs (A B : E →ₗ[ℝ] E) : Prop :=
  ∀ r : ℝ, 0 < r → ∃ k : E ≃ₜ E, (∀ x ∉ ball 0 r, k x = x) ∧
    (∀ᶠ x in 𝓝 0, A (k x) = B x) ∧ (∀ x, A (k x) = x → x = 0)

variable {A B C : E →ₗ[ℝ] E}

theorem Installs.trans (h : Installs A B) (h' : Installs B C) : Installs A C := by
  intro r hr
  obtain ⟨k, hk, he, hfix⟩ := h r hr
  obtain ⟨s, hs, hs'⟩ := Metric.mem_nhds_iff.mp (he.and (ball_mem_nhds 0 hr))
  obtain ⟨l, hl, he', hfix'⟩ := h' s hs
  have hball (x) (hx : x ∈ ball 0 s) : A (k (l x)) = B (l x) := by
    have h : l x ∈ ball 0 s := by
      by_contra h'
      exact h' ((l.injective (hl _ h')).symm ▸ hx)
    exact (hs' h).1
  refine ⟨l.trans k, fun x hx ↦ ?_, ?_, fun x hx ↦ ?_⟩
  · rw [Homeomorph.trans_apply, hl x (fun h ↦ hx (hs' h).2), hk x hx]
  · filter_upwards [ball_mem_nhds 0 hs, he'] with x hx hx'
    exact (hball x hx).trans hx'
  · rw [Homeomorph.trans_apply] at hx
    by_cases hb : x ∈ ball 0 s
    · exact hfix' x ((hball x hb).symm.trans hx)
    rw [hl x hb] at hx
    exact hfix x hx

/-- A change supported in the unit ball can be rescaled. -/
theorem Installs.of_unit {k : E ≃ₜ E} (hk : ∀ x, 1 ≤ ‖x‖ → k x = x)
    (he : ∀ x, ‖x‖ ≤ 1 / 2 → A (k x) = B x)
    (hf : ∀ x, A (k x) = x → x = 0) : Installs A B := by
  intro r hr
  let g : E ≃ₜ E := Homeomorph.smulOfNeZero r hr.ne'
  have hn (x) : ‖g x‖ = r * ‖x‖ := by
    change ‖r • x‖ = _
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr]
  have hg (x) (M : E →ₗ[ℝ] E) : M (g x) = g (M x) := map_smul M r x
  have hd (x) : g x = 0 ↔ x = 0 := smul_eq_zero_iff_right hr.ne'
  refine ⟨(g.symm.trans k).trans g, fun x hx ↦ ?_, ?_, fun x hx ↦ ?_⟩
  · obtain ⟨v, rfl⟩ := g.surjective x
    rw [mem_ball_zero_iff, hn, not_lt] at hx
    rw [Homeomorph.trans_apply, Homeomorph.trans_apply, g.symm_apply_apply]
    rw [hk _ (le_of_mul_le_mul_left ((mul_one _).trans_le hx) hr)]
  · filter_upwards [ball_mem_nhds (0:E) (half_pos hr)] with y hy
    obtain ⟨v, rfl⟩ := g.surjective y
    rw [mem_ball_zero_iff, hn] at hy
    have h : ‖v‖ ≤ 1 / 2 := le_of_mul_le_mul_left (by linarith) hr
    rw [Homeomorph.trans_apply, Homeomorph.trans_apply, g.symm_apply_apply, hg, he v h, hg]
  · obtain ⟨v, rfl⟩ := g.surjective x
    rw [Homeomorph.trans_apply, Homeomorph.trans_apply, g.symm_apply_apply, hg] at hx
    exact (hd v).mpr (hf v (g.injective hx))

end TopologyByExample.FixedPointIndex.Cancellation
