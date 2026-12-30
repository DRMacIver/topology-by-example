/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Moving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Ring

/-!
# Lifting line segments at positive height

Two points of positive height determine a unique lifted line segment.
We use such segments to contract the positive parts of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ}

/-- Affine interpolation of real coordinates. -/
noncomputable def mix (s : I) (a b : ℝ) : ℝ :=
  (1 - s) * a + s * b

@[simp] theorem mix_zero (a b : ℝ) : mix 0 a b = a := by simp [mix]

@[simp] theorem mix_one (a b : ℝ) : mix 1 a b = b := by simp [mix]

@[simp] theorem mix_self (s : I) (a : ℝ) : mix s a a = a := by unfold mix; ring

theorem mix_le (s : I) {a b c d : ℝ} (ha : a ≤ c) (hb : b ≤ d) :
    mix s a b ≤ mix s c d :=
  add_le_add (mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr s.property.2))
    (mul_le_mul_of_nonneg_left hb s.property.1)

theorem mix_lt (s : I) {a b c d : ℝ} (ha : a < c) (hb : b < d) :
    mix s a b < mix s c d := by
  rcases s.property.1.eq_or_lt with hs | hs
  · rw [show s = 0 from Subtype.ext hs.symm, mix_zero, mix_zero]
    exact ha
  exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left ha.le
    (sub_nonneg.mpr s.property.2)) (mul_lt_mul_of_pos_left hb hs)

theorem abs_mix (s : I) (a b : ℝ) :
    |mix s a b| ≤ mix s |a| |b| := by
  unfold mix
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul, abs_of_nonneg s.property.1,
    abs_of_nonneg (sub_nonneg.mpr s.property.2)]

theorem mix_close (s : I) {a b c r : ℝ} (ha : |a - c| < r) (hb : |b - c| < r) :
    |mix s a b - c| < r := by
  rw [show mix s a b - c = mix s (a - c) (b - c) by unfold mix; ring]
  exact (abs_mix _ _ _).trans_lt ((mix_lt s ha hb).trans_eq (mix_self _ _))

theorem mix_unit (s : I) {a b : ℝ} (ha : |a| ≤ 1) (hb : |b| ≤ 1) :
    |mix s a b| ≤ 1 :=
  (abs_mix _ _ _).trans ((mix_le s ha hb).trans_eq (mix_self _ _))

/-- Lifted line segment. At zero height its value at a site
would depend on the default lift, so we only use positive heights. -/
noncomputable def segment (s : I) (p q : Space E) : Space E :=
  up E (mix s (t p) (t q), mix s (u p) (u q), mix s (v p) (v q))
    ⟨mix_unit s (abs_t _) (abs_t _),
      (abs_mix _ _ _).trans (mix_le s (abs_u _) (abs_u _)),
      (mix_le s (le_v _) (le_v _)).trans_eq (mix_self _ _)⟩

@[simp] theorem t_segment (s : I) (p q : Space E) :
    t (segment s p q) = mix s (t p) (t q) := rfl

@[simp] theorem u_segment (s : I) (p q : Space E) :
    u (segment s p q) = mix s (u p) (u q) := rfl

@[simp] theorem v_segment (s : I) (p q : Space E) :
    v (segment s p q) = mix s (v p) (v q) := rfl

theorem segment_positive (s : I) {p q : Space E} (hp : 0 < v p) (hq : 0 < v q) :
    0 < v (segment s p q) :=
  (mix_self s 0).symm.trans_lt (mix_lt s hp hq)

theorem eq_of_base {p q : Space E} (hp : 0 < v p) (h : base p = base q) : p = q :=
  point_eq h fun _ ↦ determined h fun he ↦ hp.ne' he.2

/-- Interpolating between maps of positive height gives a homotopy
whenever every segment stays in the target. -/
theorem homotopic_segment {M : Type*} [TopologicalSpace M] {U : Set (Space E)}
    {f g : C(M, U)} (hf : ∀ m, 0 < v (f m).val) (hg : ∀ m, 0 < v (g m).val)
    (hs : ∀ s m, segment s (f m).val (g m).val ∈ U) : f.Homotopic g := by
  let H (a : I × M) := segment a.1 (f a.2).val (g a.2).val
  have hc : Continuous H := by
    refine continuous_positive (f := H) ?_ (fun a ↦ segment_positive a.1 (hf a.2) (hg a.2))
    change Continuous fun a : I × M ↦
      (mix a.1 (t (f a.2).val) (t (g a.2).val),
        mix a.1 (u (f a.2).val) (u (g a.2).val), mix a.1 (v (f a.2).val) (v (g a.2).val))
    unfold mix
    fun_prop
  refine homotopic_in H hc (fun a ↦ hs _ _) ?_ ?_
  · intro m
    symm
    apply eq_of_base (hf m)
    exact Prod.ext (mix_zero _ _).symm (Prod.ext (mix_zero _ _).symm (mix_zero _ _).symm)
  intro m
  symm
  apply eq_of_base (hg m)
  exact Prod.ext (mix_one _ _).symm (Prod.ext (mix_one _ _).symm (mix_one _ _).symm)

end TopologyByExample.LuzinResolution
