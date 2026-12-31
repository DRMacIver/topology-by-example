/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Parametric.Extend
import Mathlib.Tactic.Linarith

/-!
# Moving the family construction to a specified ball

Use a fixed affine change of scale in both domain and codomain, so
dependence on the original parameters remains continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {T : Type*} [TopologicalSpace T] [T2Space T] [CompactSpace T]
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]
    {h : T → OpenPartialHomeomorph V V}

/-- Parametric filling at any centre and scale. -/
theorem fill_one (c : V) {r : ℝ} (hr : 0 < r)
    (hh : ∀ t x, r < dist x c → dist x c < 10 * r →
      x ∈ (h t).source ∧ dist (h t x) x < r / 40)
    (hv : Varies h {x | r < dist x c ∧ dist x c < 10 * r}) :
    ∃ H : T → OpenPartialHomeomorph V V, Varies H (ball c (10 * r)) ∧
      ∀ t, (H t).source = ball c (10 * r) ∧ H t c = c ∧
        (∀ x, 6 * r ≤ dist x c → dist x c < 10 * r → H t x = h t x) ∧
        MapsTo (H t) (ball c (8 * r)) (ball c (9 * r)) := by
  let e : V ≃ₜ V := (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addRight c)
  have e₀ : e 0 = c := by
    change r • (0 : V) + c = c
    simp
  have ed (x y : V) : dist (e x) (e y) = dist x y * r := by
    change dist (r • x + c) (r • y + c) = _
    rw [dist_add_right, dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos hr,
      mul_comm, dist_eq_norm]
  have er (x : V) : dist (e x) c = ‖x‖ * r := by
    rw [← e₀, ed, dist_zero_right]
  have eb (x : V) {a : ℝ} : e x ∈ ball c (a * r) ↔ x ∈ ball 0 a := by
    rw [mem_ball, er, mul_lt_mul_iff_left₀ hr, mem_ball_zero_iff]
  have em : MapsTo e {x | 1 < ‖x‖ ∧ ‖x‖ < 10} {x | r < dist x c ∧ dist x c < 10 * r} := by
    intro x hx
    exact ⟨by simpa [er] using mul_lt_mul_of_pos_right hx.1 hr,
      by rw [er]; exact mul_lt_mul_of_pos_right hx.2 hr⟩
  have hf : Family (transfer e h) := by
    refine ⟨fun t x hx hx' ↦ ?_, hv.transfer e em⟩
    obtain ⟨hl, hu⟩ := em (x := x) ⟨hx, hx'⟩
    obtain ⟨hs, hd⟩ := hh t _ hl hu
    refine ⟨hs, (mul_lt_mul_iff_left₀ hr).mp ?_⟩
    rw [← ed, transfer_apply, e.apply_symm_apply]
    linarith
  obtain ⟨F, hc, hs⟩ := hf.extend
  have he (t : T) (x : V) : transfer e.symm F t (e x) = e (F t x) := by
    rw [transfer_apply, e.symm_apply_apply, Homeomorph.symm_symm]
  refine ⟨transfer e.symm F, hc.transfer e.symm ?_, fun t ↦ ?_⟩
  · intro x hx
    exact (eb _).mp (by rwa [e.apply_symm_apply])
  obtain ⟨hu, hz, ha, hm, _⟩ := hs t
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext y
    obtain ⟨x, rfl⟩ := e.surjective y
    change e.symm (e x) ∈ (F t).source ↔ _
    rw [e.symm_apply_apply, hu, eb]
  · rw [← e₀, he, hz]
  · intro y
    obtain ⟨x, rfl⟩ := e.surjective y
    rw [er, mul_le_mul_iff_left₀ hr, mul_lt_mul_iff_left₀ hr]
    intro hl hu
    rw [he, ha x hl hu, transfer_apply, e.apply_symm_apply]
  · intro y
    obtain ⟨x, rfl⟩ := e.surjective y
    rw [eb, he, eb]
    exact fun hy ↦ hm hy

end TopologyByExample.FixedPointIndex.CollarFill
