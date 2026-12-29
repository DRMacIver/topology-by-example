/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Correct
import Mathlib.Tactic.Linarith

/-!
# Realize a bounded graph over a compact axial set

Two shears translate the transverse coordinates successively. Both
speeds depend only on the first coordinate, which neither changes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

open Sweep

variable {l : ℝ}

variable {γ η : ℝ → Shift} {f g : Pt ≃ₜ Pt}

theorem axial_shear {a : ℝ → ℝ} {d : Pt} (hk : IsCompact K) (ho : IsOpen O)
    (hs : ∀ x ∈ K, ball x (2 * β) ⊆ O) (hβ : 0 < β)
    (ha : Continuous a) (hr : Rules univ a) (hp : ∀ t, a t ∈ Icc 0 β)
    (hd : d 0 = 0) (hn : ‖d‖ ≤ 1) :
    ∃ f : Pt ≃ₜ Pt, Adjustment O f ∧ (∀ x ∈ K, f x = x + (a (x 0)) • d) ∧
      ∀ x, dist (f x) x ≤ β := by
  have hmove (x : Pt) (t) (ht : t ∈ Icc 0 (a (x 0))) : dist (x + t • d) x ≤ β := by
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_nonneg ht.1]
    exact (mul_le_of_le_one_right ht.1 hn).trans (ht.2.trans (hp _).2)
  have hi (x : Pt) (t : ℝ) : a ((x + t • d) 0) = a (x 0) := by
    rw [Pi.add_apply, Pi.smul_apply, hd, smul_zero, add_zero]
  obtain ⟨f, hf, he⟩ := Adjustment.shear (ha.comp (continuous_apply 0))
    (hr.after ((Rules.identity _).evaluate 0)) (fun _ ↦ (hp _).1) hi hk ho
    (fun x hx t ht ↦ hs x hx (mem_ball.mpr ((hmove x t ht).trans_lt (by linarith))))
  refine ⟨f, hf, fun x hx ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨t, -, h, he'⟩ := he x
    rw [h, he' hx]
    rfl
  obtain ⟨t, ht, h, -⟩ := he x
  rw [h]
  exact hmove _ _ ht

theorem lift_graph (hk : IsCompact K) (ho : IsOpen O) (hs : Buffer K O β) (hβ : 0 < β)
    (hc : Continuous γ) (hr : Rules univ γ) (hb : ∀ t, Bounded β (γ t)) :
    ∃ g : Pt ≃ₜ Pt, Adjustment O g ∧
      (∀ t, axis t ∈ K → g (axis t) = atShift t (γ t)) ∧
      (∀ x, dist (g x) x ≤ 2 * β) := by
  have hd : ‖vec 0 1 0‖ ≤ 1 := (pi_norm_le_iff_of_nonneg zero_le_one).mpr
    (all (by simp) (by simp) (by simp))
  have hd' : ‖vec 0 0 1‖ ≤ 1 := (pi_norm_le_iff_of_nonneg zero_le_one).mpr
    (all (by simp) (by simp) (by simp))
  obtain ⟨f, hf, he, hf'⟩ := axial_shear hk ho (fun _ hx ↦
    (ball_subset_ball (by linarith : 2 * β ≤ 4 * β)).trans (hs.ball_subset hβ hx)) hβ
    hc.fst hr.fst (fun _ ↦ (hb _).1) rfl hd
  have hm : ∀ x ∈ f '' K, ball x (2 * β) ⊆ O := by
    rintro _ ⟨x, hx, rfl⟩ y hy
    exact hs.ball_subset hβ hx (mem_ball.mpr (by
      linarith [mem_ball.mp hy, hf' x, dist_triangle y (f x) x]))
  obtain ⟨g, hg, he', hg'⟩ := axial_shear (hk.image f.continuous) ho hm hβ
    hc.snd hr.snd (fun _ ↦ (hb _).2) rfl hd'
  refine ⟨f.trans g, hf.trans hg, fun t ht ↦ ?_, fun x ↦ ?_⟩
  · rw [Homeomorph.trans_apply, he' _ (mem_image_of_mem f ht), he _ ht]
    apply eq <;> simp [axis, atShift]
  rw [Homeomorph.trans_apply]
  linarith [dist_triangle (g (f x)) (f x) x, hg' (f x), hf' x]

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
