/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PlaneMotions.MotionGroup
import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Closed images of the motion group

If a continuous homomorphism does not kill all translations, the image of a
sphere of translations avoids the identity. Commuting a large translation with
a small rotation produces a translation on this sphere. Hence the translations
mapped into a sufficiently small identity neighborhood form a bounded set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PlaneMotions

open Opit2Ch38To55 Metric
open scoped Pointwise

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    {φ : Motion →* H}

omit [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H] in
private theorem avoids {v : ℂ} (hv : φ (shift v) ≠ 1) :
    (1 : H) ∉ (φ ∘ shift) '' sphere 0 ‖v‖ := by
  rintro ⟨z, hz, he⟩
  have hne : v ≠ 0 := by rintro rfl; simp at hv
  have hm : ‖z‖ = ‖v‖ := mem_sphere_zero_iff_norm.mp hz
  let q : Circle := ⟨z / v, mem_sphere_zero_iff_norm.mpr (by
    rw [norm_div, hm, div_self (norm_ne_zero_iff.mpr hne)])⟩
  have hq : (q : ℂ) * v = z := div_mul_cancel₀ _ hne
  change φ (shift z) = 1 at he
  rw [← hq, ← conjugate, map_mul, map_mul, map_inv] at he
  apply hv
  calc
    φ (shift v) = (φ (turn q))⁻¹ *
        (φ (turn q) * φ (shift v) * (φ (turn q))⁻¹) * φ (turn q) := by group
    _ = 1 := by rw [he]; simp

private theorem control (hc : Continuous φ) {v : ℂ} (hv : φ (shift v) ≠ 1) :
    ∃ (V : Set H) (R : ℝ), IsOpen V ∧ 1 ∈ V ∧ ∀ z, φ (shift z) ∈ V → ‖z‖ ≤ R := by
  let K := (φ ∘ shift) '' sphere 0 ‖v‖
  have hk : IsCompact K := (isCompact_sphere _ _).image (hc.comp cont_shift)
  let f (p : H × ℝ) :=
    φ (turn (Circle.exp p.2)) * p.1 * (φ (turn (Circle.exp p.2)))⁻¹ * p.1⁻¹
  have hq : Continuous (fun p : H × ℝ ↦ φ (turn (Circle.exp p.2))) :=
    hc.comp (cont_turn.comp (Circle.exp.continuous.comp continuous_snd))
  have hf : Continuous f := ((hq.mul continuous_fst).mul hq.inv).mul continuous_fst.inv
  have he : ((1 : H), (0 : ℝ)) ∈ f ⁻¹' Kᶜ := by
    rw [mem_preimage, show f (1, 0) = 1 by simp [f]]
    exact avoids hv
  obtain ⟨V, W, ho, hw, hv', hw', hs⟩ :=
    isOpen_prod_iff.mp (hk.isClosed.isOpen_compl.preimage hf) 1 0 he
  obtain ⟨ε, hε, hwε⟩ := Metric.isOpen_iff.mp hw 0 hw'
  let t := min (ε / 2) Real.pi
  have ht : 0 < t := lt_min (by positivity) Real.pi_pos
  have ht' : t < 2 * Real.pi :=
    (min_le_right _ Real.pi).trans_lt (by linarith [Real.pi_pos])
  have hne : Circle.exp t ≠ 1 := by
    intro h
    apply ht.ne'
    exact Circle.exp_injOn_Icc (a := 0) (b := t) (by simpa using ht') (right_mem_Icc.mpr ht.le)
      (left_mem_Icc.mpr ht.le) (h.trans Circle.exp_zero.symm)
  let a (s : ℝ) := ‖(Circle.exp s : ℂ) - 1‖
  have ha : 0 < a t :=
    norm_pos_iff.mpr (sub_ne_zero.mpr (mt Circle.coe_eq_one.mp hne))
  refine ⟨V, ‖v‖ / a t, ho, hv', fun z hz ↦ ?_⟩
  by_contra! h
  have hc' : Continuous (fun s ↦ a s * ‖z‖) :=
    ((continuous_subtypeVal.comp Circle.exp.continuous).sub continuous_const).norm.mul
      continuous_const
  obtain ⟨s, ⟨hsl, hsr⟩, hse⟩ :=
    intermediate_value_Icc ht.le hc'.continuousOn
      (show ‖v‖ ∈ Icc (a 0 * ‖z‖) (a t * ‖z‖) from
        ⟨by simp [a], by rw [mul_comm]; exact ((div_lt_iff₀ ha).mp h).le⟩)
  have hsw : s ∈ W := by
    apply hwε
    rw [mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg hsl]
    exact hsr.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε))
  have hnk : f (φ (shift z), s) ∉ K := hs (show (φ (shift z), s) ∈ V ×ˢ W from ⟨hz, hsw⟩)
  apply hnk
  refine ⟨((Circle.exp s : ℂ) - 1) * z, mem_sphere_zero_iff_norm.mpr ?_, ?_⟩
  · rw [norm_mul]
    exact hse
  · rw [comp_apply, ← move, map_mul, map_mul, map_mul, map_inv, map_inv]

private theorem closed_translations (hc : Continuous φ) :
    IsClosed (range (φ ∘ shift)) := by
  by_cases h : ∀ z, φ (shift z) = 1
  · rw [show φ ∘ shift = fun _ ↦ (1 : H) from funext h, range_const]
    exact isClosed_singleton
  push Not at h
  obtain ⟨v, hv⟩ := h
  obtain ⟨V, R, ho, he, hR⟩ := control hc hv
  apply isClosed_of_closure_subset
  intro x hx
  let W := {y : H | y⁻¹ * x ∈ V}
  have hw : IsOpen W := ho.preimage (continuous_inv.mul continuous_const)
  obtain ⟨_, hw', z, rfl⟩ := mem_closure_iff.mp hx W hw (by simpa [W] using he)
  let U := {y : H | (φ (shift z))⁻¹ * y ∈ V}
  have hu : IsOpen U := ho.preimage (continuous_const.mul continuous_id)
  let B := closedBall z R
  have hsubset : U ∩ range (φ ∘ shift) ⊆ (φ ∘ shift) '' B := by
    rintro _ ⟨hu', w, rfl⟩
    have hs : shift (w - z) = (shift z)⁻¹ * shift w := by
      apply Motion.ext <;> simp [sub_eq_add_neg, add_comm]
    refine ⟨w, ?_, rfl⟩
    rw [show B = closedBall z R from rfl, mem_closedBall, dist_eq_norm]
    apply hR
    rw [hs, map_mul, map_inv]
    exact hu'
  have hk : IsCompact B := isCompact_closedBall z R
  apply image_subset_range _ _
  apply closure_minimal hsubset (hk.image (hc.comp cont_shift)).isClosed
  refine mem_closure_iff.mpr fun S hs hx' ↦ ?_
  obtain ⟨y, ⟨hy, hy'⟩, hmem⟩ := mem_closure_iff.mp hx (S ∩ U) (hs.inter hu) ⟨hx', hw'⟩
  exact ⟨y, hy, hy', hmem⟩

theorem closed_range (hc : Continuous φ) : IsClosed (range φ) := by
  have eq : range φ = range (φ ∘ shift) * range (φ ∘ turn) := by
    ext x
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨_, ⟨a.v, rfl⟩, _, ⟨a.q, rfl⟩, by simp [← map_mul, decomp]⟩
    · rintro ⟨_, ⟨z, rfl⟩, _, ⟨u, rfl⟩, rfl⟩
      exact ⟨shift z * turn u, map_mul _ _ _⟩
  rw [eq]
  exact (closed_translations hc).mul_right_of_isCompact (isCompact_range (hc.comp cont_turn))

/-- Every Hausdorff homomorphic image of the motion group is Raikov-complete. -/
theorem complete : IsHCompleteGroup Motion := by
  refine ⟨inferInstance, inferInstance, fun H _ _ φ ht hs hc hsur ↦ ?_⟩
  refine ⟨ht, hs, fun K _ _ ψ _ _ he ↦ ?_⟩
  have e : range (ψ.comp φ) = range ψ := by
    change range (ψ ∘ φ) = range ψ
    rw [range_comp, range_eq_univ.mpr hsur, image_univ]
  rw [← e]
  exact closed_range (he.continuous.comp hc)

end TopologyByExample.OpenProblems.Resolved.PlaneMotions
