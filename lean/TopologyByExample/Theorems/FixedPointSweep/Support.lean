/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Cutoff
public import TopologyByExample.Theorems.FixedPointSweep.RuleLipschitz
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Piecewise affine cutoffs on spacetime

A finite maximum of tents on small balls around a compact set
gives a cutoff supported in any prescribed open neighbourhood.
Scaling down an arbitrary continuous finite affine perturbation
makes its addition to the identity a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {K O : Set (E m)}

theorem Rules.full_norm {X : Type*} [AddCommGroup X] [Module ℝ X] {U : Set X}
    {f : X → E m} (hf : Rules U f) : Rules U (fun x ↦ ‖f x‖) :=
  hf.fst.sup_norm.maximum hf.snd.abs

theorem Rules.full_tent {f : E m → E m} (h : Rules univ f) (r d : ℝ) :
    Rules univ (fun x ↦ Sweep.tent r d (f x)) := by
  simpa only [Sweep.tent, smul_eq_mul, div_eq_inv_mul] using
    (Rules.mul d⁻¹ ((Rules.const univ (r + d)).sub h.full_norm)).clip

theorem supported (hk : IsCompact K) (ho : IsOpen O) (hs : K ⊆ O) :
    ∃ f : E m → ℝ, Continuous f ∧ Rules univ f ∧ (∀ x, 0 ≤ f x) ∧
      (∀ x ∉ O, f x = 0) ∧ ∀ x ∈ K, 1 ≤ f x := by
  refine hk.induction_on ?_ ?_ ?_ ?_
  · exact ⟨fun _ ↦ 0, continuous_const, Rules.const _ _, fun _ ↦ le_rfl, fun _ _ ↦ rfl,
      fun _ h ↦ (notMem_empty _ h).elim⟩
  · rintro S T h ⟨f, c, r, p, o, g⟩
    exact ⟨f, c, r, p, o, fun x hx ↦ g x (h hx)⟩
  · rintro S T ⟨f, c, r, p, o, h⟩ ⟨g, d, s, q, e, k⟩
    refine ⟨fun x ↦ max (f x) (g x), c.max d, r.maximum s, fun x ↦ le_max_of_le_left (p x),
      fun x hx ↦ by simp only [o x hx, e x hx, max_self], ?_⟩
    rintro x (hx | hx)
    · exact le_max_of_le_left (h x hx)
    · exact le_max_of_le_right (k x hx)
  · intro x hx
    obtain ⟨r, hr, hr'⟩ := Metric.isOpen_iff.mp ho x (hs hx)
    have hd := half_pos hr
    refine ⟨Metric.ball x (r / 2), mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds _ hd),
      fun z ↦ tent (r / 2) (r / 2) (z - x), ?_,
      ((Rules.identity univ).sub (Rules.const _ x)).full_tent _ _,
      fun _ ↦ (clip_mem _).1, ?_, ?_⟩
    · unfold tent clip; fun_prop
    · intro z hz
      apply tent_out hd
      rw [add_halves, ← dist_eq_norm]
      exact le_of_not_gt fun h ↦ hz (hr' h)
    · intro z hz
      exact (tent_in hd (show ‖z - x‖ ≤ r / 2 by
        rw [← dist_eq_norm]; exact (Metric.mem_ball.mp hz).le)).ge

theorem small_addition {v : E m → E m} (hc : Continuous v) (hr : Rules univ v) :
    ∃ c : ℝ, 0 < c ∧ c ≤ 1 ∧ ∃ e : E m ≃ₜ E m, ∀ x, e x = x + c • v x := by
  obtain ⟨K, hK⟩ := hr.lipschitz hc
  let c := 1 / 2 / ((K : ℝ) + 1)
  have hp : 0 < c := by unfold c; positivity
  have h : c * (K + 1 : ℝ) = 1 / 2 := div_mul_cancel₀ _ (by positivity)
  have hl : c * K ≤ 1 / 2 :=
    (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right zero_le_one) hp.le).trans h.le
  refine ⟨c, hp, ?_, perturb (v := fun x ↦ c • v x) ?_⟩
  · rw [mul_add, mul_one] at h
    linarith [mul_nonneg hp.le K.coe_nonneg]
  · intro x y
    rw [dist_smul₀, Real.norm_eq_abs, abs_of_pos hp]
    apply (mul_le_mul_of_nonneg_left (hK.dist_le_mul x y) hp.le).trans
    rw [← mul_assoc, div_eq_inv_mul]
    simpa only [one_div] using mul_le_mul_of_nonneg_right hl (dist_nonneg (x := x) (y := y))

end TopologyByExample.FixedPointIndex.Sweep
