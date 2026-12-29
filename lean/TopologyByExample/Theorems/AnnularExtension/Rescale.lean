/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Extension
public import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Tactic.Linarith

/-!
# Annular filling at an arbitrary centre and scale

Apply the unit-scale construction in affine coordinates and translate
the two-sided control of the image back into the original metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

/-- The annular extension theorem at a given centre and positive scale. -/
theorem fill_annulus_at (c : E) {r : ℝ} (hr : 0 < r) (h : OpenPartialHomeomorph E E)
    (hh : ∀ x, r < dist x c → dist x c < 10 * r →
      x ∈ h.source ∧ dist (h x) x < r / 10) :
    ∃ H : OpenPartialHomeomorph E E, H.source = ball c (10 * r) ∧ H c = c ∧
      (∀ x, 6 * r ≤ dist x c → dist x c < 10 * r → H x = h x) ∧
      MapsTo H (ball c (8 * r)) (ball c (9 * r)) ∧
      ball c (7 * r) ⊆ H '' ball c (8 * r) := by
  let e : E ≃ₜ E := (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addRight c)
  have e₀ : e 0 = c := by
    change r • (0 : E) + c = c
    simp
  have ed (x y : E) : dist (e x) (e y) = dist x y * r := by
    change dist (r • x + c) (r • y + c) = _
    rw [dist_add_right, dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos hr,
      mul_comm, dist_eq_norm]
  have er (x : E) : dist (e x) c = ‖x‖ * r := by
    rw [← e₀, ed, dist_zero_right]
  have eb (x : E) {a : ℝ} : e x ∈ ball c (a * r) ↔ x ∈ ball 0 a := by
    rw [mem_ball, er, mul_lt_mul_iff_left₀ hr, mem_ball_zero_iff]
  let f := (e.transOpenPartialHomeomorph h).transHomeomorph e.symm
  have hf (x : E) (hx : 1 < ‖x‖) (hx' : ‖x‖ < 10) :
      x ∈ f.source ∧ dist (f x) x < 1 / 10 := by
    obtain ⟨hs, hd⟩ := hh (e x) (by simpa [er] using mul_lt_mul_of_pos_right hx hr)
      (by rw [er]; exact mul_lt_mul_of_pos_right hx' hr)
    refine ⟨hs, (mul_lt_mul_iff_left₀ hr).mp ?_⟩
    rw [← ed, show f x = e.symm (h (e x)) from rfl, e.apply_symm_apply]
    linarith
  obtain ⟨F, hs, hz, ha, hm, hb⟩ := fill_annulus f hf
  let H := (e.symm.transOpenPartialHomeomorph F).transHomeomorph e
  have he (x : E) : H (e x) = e (F x) := by
    change e (F (e.symm (e x))) = _
    rw [e.symm_apply_apply]
  refine ⟨H, ?_, ?_, ?_, ?_, ?_⟩
  · ext y
    obtain ⟨x, rfl⟩ := e.surjective y
    change e.symm (e x) ∈ F.source ↔ _
    rw [e.symm_apply_apply, hs, eb]
  · rw [← e₀, he, hz]
  · intro y
    obtain ⟨x, rfl⟩ := e.surjective y
    rw [er, mul_le_mul_iff_left₀ hr, mul_lt_mul_iff_left₀ hr]
    intro hl hu
    rw [he, ha x hl hu, show f x = e.symm (h (e x)) from rfl, e.apply_symm_apply]
  · intro y
    obtain ⟨x, rfl⟩ := e.surjective y
    rw [eb, he, eb]
    exact fun h ↦ hm h
  · intro y
    obtain ⟨x, rfl⟩ := e.surjective y
    rw [eb]
    intro hx
    obtain ⟨z, hz, rfl⟩ := hb hx
    exact ⟨e z, (eb _).mpr hz, he z⟩

end TopologyByExample.FixedPointIndex
