/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Segments
import Mathlib.Tactic.FunProp

/-!
# Paths in a triangular cross-section

An exceptional point records the initial slope of a path leaving
the axis. Interpolating that slope and the height gives many paths
that meet only at the starting point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ}

/-- A point specifies a slope in the triangular section.
At zero height a free coordinate prescribes this slope. -/
def Slope (p : Space E) (a : ℝ) : Prop :=
  |a| ≤ 1 ∧ v p * a = u p ∧ ∀ x, Over p x → z x p = a

theorem slope (p : Space E) : ∃ a, Slope p a := by
  rcases (nonneg_v p).eq_or_lt with h|h
  · have hu : u p = 0 := abs_eq_zero.mp
      (le_antisymm ((abs_u p).trans_eq h.symm) (abs_nonneg _))
    by_cases hx : ∃ x, Over p x
    · obtain ⟨x, hx⟩ := hx
      exact ⟨z x p, abs_z x p, by rw [← h, zero_mul, hu], fun y hy ↦ by rw [hy.unique hx]⟩
    exact ⟨0, by simp, by rw [mul_zero, hu], fun x he ↦ (hx ⟨x, he⟩).elim⟩
  refine ⟨u p / v p, ?_, mul_div_cancel₀ _ h.ne', fun _ he ↦ (h.ne' he.2).elim⟩
  rw [abs_div, abs_of_pos h, div_le_one h]
  exact abs_u _

variable {p : Space E} {a c b : ℝ}

/-- Interpolate the slope and height simultaneously at fixed position
along the prism. -/
noncomputable def ray (ha : Slope p a) (hc : |c| ≤ 1) (hb : b ∈ Ioo (0 : ℝ) 1) (s : I) :
    Space E :=
  lift E (t p, mix s (v p) b * mix s a c, mix s (v p) b) (by
    have hn : 0 ≤ mix s (v p) b :=
      (mix_self _ _).symm.trans_le (mix_le s (nonneg_v p) hb.1.le)
    refine ⟨abs_t _, ?_, (mix_le s (le_v p) hb.2.le).trans_eq (mix_self _ _)⟩
    exact (abs_mul _ _).trans_le (by
      rw [abs_of_nonneg hn]
      exact mul_le_of_le_one_right hn (mix_unit _ ha.1 hc)))
    (mix s a c) (mix_unit _ ha.1 hc)

variable (ha : Slope p a) (hc : |c| ≤ 1) (hb : b ∈ Ioo (0 : ℝ) 1)

@[simp] theorem t_ray (s : I) : t (ray ha hc hb s) = t p := rfl

@[simp] theorem u_ray (s : I) : u (ray ha hc hb s) = mix s (v p) b * mix s a c := rfl

@[simp] theorem v_ray (s : I) : v (ray ha hc hb s) = mix s (v p) b := rfl

theorem z_ray (s : I) {x : E} (h : t p = x) : z x (ray ha hc hb s) = mix s a c := by
  change coord _ (t p, mix s (v p) b * mix s a c, mix s (v p) b) (mix s a c) = _
  simp only [coord, h, sub_self, abs_zero, signal, zero_mul, add_zero]
  split
  · rfl
  next hn => exact mul_div_cancel_left₀ _ hn

theorem ray_zero : ray ha hc hb 0 = p := by
  have hu : u (ray ha hc hb 0) = u p := by rw [u_ray, mix_zero, mix_zero, ha.2.1]
  have he : base (ray ha hc hb 0) = base p :=
    Prod.ext rfl (Prod.ext hu (mix_zero _ _))
  refine point_eq he fun x ↦ ?_
  by_cases h : Over p x
  · rw [z_ray _ _ _ _ h.1, mix_zero, ha.2.2 x h]
  exact (determined he.symm h).symm

theorem continuous_ray : Continuous (ray ha hc hb) := by
  have hbase : Continuous (base ∘ ray ha hc hb) := by
    change Continuous fun s ↦ (t p, mix s (v p) b * mix s a c, mix s (v p) b)
    unfold mix
    fun_prop
  refine continuous_iff_continuousAt.mpr fun s ↦ tendsto_of_coordinates (hbase.tendsto s) ?_
  intro x hx
  have hz : z x ∘ ray ha hc hb = fun r ↦ mix r a c := funext fun r ↦ z_ray _ _ _ r hx.1
  rw [hz, z_ray ha hc hb s hx.1]
  exact (show Continuous fun r ↦ mix r a c by unfold mix; fun_prop).tendsto _

end TopologyByExample.LuzinResolution
