/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Stretch
public import TopologyByExample.Spaces.HoehnCopies.Phase
import Mathlib.Tactic.Linarith

/-!
# Ambient extension of all five radial clocks

The slope is undefined at height zero. Both displacements there are
controlled by the change of height, which tends to zero. Composing the
five continuous injections realizes all changes of parameter at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

variable {g : ℝ → ℝ}

private theorem weight_bound (d : Arm) (s : ℝ) : |s| * weight d s ≤ 3 := by
  rcases (weight_nonneg d s).eq_or_lt with he | he
  · rw [← he, mul_zero]
    norm_num
  have ht : |s - slope d| < 1 := by
    have := lt_max_iff.mp he
    linarith [this.resolve_left (lt_irrefl _)]
  have hd : (d.val : ℝ) ≤ 4 := by exact_mod_cast (show d.val ≤ 4 by omega)
  obtain ⟨hl, hu⟩ := abs_lt.mp ht
  unfold slope at hl hu
  refine (mul_le_of_le_one_right (abs_nonneg s) (weight_le _ _)).trans ?_
  exact abs_le.mpr ⟨by linarith [Nat.cast_nonneg (α := ℝ) d.val], by linarith⟩

theorem radialMap_bound (d : Arm) (g : ℝ → ℝ) (z : Plane) :
    dist (radialMap d g z) z ≤ 3 * |g z.2 - z.2| := by
  simp only [Prod.dist_eq, Real.dist_eq, radialMap, blend, add_sub_cancel_left, abs_mul,
    abs_of_nonneg (weight_nonneg _ _), max_le_iff]
  rw [← mul_assoc]
  exact ⟨mul_le_mul_of_nonneg_right (weight_bound d _) (abs_nonneg _),
    mul_le_mul_of_nonneg_right ((weight_le d _).trans (by norm_num)) (abs_nonneg _)⟩

theorem radialMap_cont (d : Arm) (hg : Continuous g) (h₀ : g 0 = 0) :
    Continuous (radialMap d g) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases hz : z.2 = 0
  · have hc : Continuous fun w : Plane ↦ 3 * |g w.2 - w.2| + dist w z := by fun_prop
    have ht := hc.tendsto z
    simp only [hz, h₀, sub_self, abs_zero, mul_zero, dist_self, add_zero] at ht
    unfold ContinuousAt
    rw [radialMap_zero d h₀ hz]
    apply tendsto_iff_dist_tendsto_zero.mpr
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht
      (fun _ ↦ dist_nonneg) fun w ↦
        (dist_triangle _ w _).trans (add_le_add (radialMap_bound d g w) le_rfl)
  have hs : ContinuousAt (fun w : Plane ↦ w.1 / w.2) z :=
    continuous_fst.continuousAt.div continuous_snd.continuousAt hz
  have hw : Continuous (weight d) := by unfold weight; fun_prop
  have hh := (hw.continuousAt.comp (x := z) hs).mul
    (((hg.comp continuous_snd).continuousAt).sub continuous_snd.continuousAt)
  exact (continuous_fst.continuousAt.add (hs.mul hh)).prodMk
    (continuous_snd.continuousAt.add hh)

private theorem partial_extension (n : ℕ) (S : Finset Arm) :
    ∃ f : Plane → Plane, Continuous f ∧ Injective f ∧
      ∀ d r, f (ray d r) = ray d (if d ∈ S then stretch n d r else r) := by
  induction S using Finset.induction_on with
  | empty => exact ⟨id, continuous_id, injective_id, fun d r ↦ by simp⟩
  | @insert a S ha ih =>
    obtain ⟨f, hf, hi, he⟩ := ih
    refine ⟨radialMap a (stretch n a) ∘ f,
      (radialMap_cont a (stretch_cont n a) (stretch_zero n a)).comp hf,
      (radialMap_inj a (stretch_strict n a) (stretch_zero n a)).comp hi, fun d r ↦ ?_⟩
    rw [comp_apply, he]
    by_cases h : a = d
    · subst d
      simp [ha, radialMap_ray a (stretch_zero n a)]
    rw [radialMap_other h (stretch_zero n a)]
    simp [Ne.symm h]

/-- A simultaneous continuous change of radial parameter on all arms. -/
theorem radial_extension (n : ℕ) :
    ∃ f : Plane → Plane, Continuous f ∧ Injective f ∧
      ∀ d r, f (ray d r) = ray d (stretch n d r) := by
  obtain ⟨f, hf, hi, he⟩ := partial_extension n Finset.univ
  exact ⟨f, hf, hi, fun d r ↦ by simpa using he d r⟩

end TopologyByExample.HoehnCopies
