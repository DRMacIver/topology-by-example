/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ
public import Mathlib.Analysis.Real.Pi.Irrational

/-!
# TBE-OP-5769: the 3-sphere has a homeomorphism of infinite order

We prove `¬ FrontierMined.PartialMatchThreeSphereHasTorsionHomeomorphismGroup`. The 3-sphere is
the group of unit quaternions, so left multiplication by the unit quaternion
`g = cos 1 + (sin 1) i` is a homeomorphism. Its `n`-th iterate is left multiplication by
`gⁿ = cos n + (sin n) i`; if it were the identity then `sin n = 0`, so `n = kπ` for an integer
`k ≠ 0`, making `π` rational. So the homeomorphism group is not torsion. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5769

open TopologyByExample TopologyByExample.OpenProblems

/-- The quaternion `cos t + (sin t) i`. -/
noncomputable def rotQuat (t : ℝ) : Quaternion ℝ := ⟨Real.cos t, Real.sin t, 0, 0⟩

lemma rotQuat_mul (s t : ℝ) : rotQuat s * rotQuat t = rotQuat (s + t) := by
  ext <;> simp [rotQuat, Real.cos_add, Real.sin_add] <;> ring

lemma norm_rotQuat (t : ℝ) : ‖rotQuat t‖ = 1 := by
  have h : ‖rotQuat t‖ * ‖rotQuat t‖ = 1 := by
    rw [← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
    simp [rotQuat, Real.cos_sq_add_sin_sq]
  nlinarith [norm_nonneg (rotQuat t), sq_nonneg (‖rotQuat t‖ - 1)]

/-- The unit quaternion `cos 1 + (sin 1) i`, as a point of the 3-sphere. -/
noncomputable def rotPoint : ThreeSphere := ⟨rotQuat 1, by simp [norm_rotQuat]⟩

lemma coe_rotPoint_pow (n : ℕ) : ((rotPoint ^ n : ThreeSphere) : Quaternion ℝ) = rotQuat n := by
  induction n with
  | zero => ext <;> simp [rotQuat]
  | succ n ih =>
    rw [pow_succ, Metric.unitSphere.coe_mul, ih]
    change rotQuat n * rotQuat 1 = _
    rw [rotQuat_mul]; push_cast; rfl

/-- TBE-OP-5769 fails: left multiplication by the unit quaternion `cos 1 + (sin 1) i` is a
homeomorphism of the 3-sphere with no positive iterate equal to the identity. -/
theorem disproved : ¬ FrontierMined.PartialMatchThreeSphereHasTorsionHomeomorphismGroup := by
  rintro ⟨h⟩
  obtain ⟨n, hn, hid⟩ := h (Homeomorph.mulLeft rotPoint)
  have key : ∀ m : ℕ, ((Homeomorph.mulLeft rotPoint : ThreeSphere ≃ₜ ThreeSphere) :
      ThreeSphere → ThreeSphere)^[m] 1 = rotPoint ^ m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih => rw [Function.iterate_succ_apply', ih]; simp [pow_succ']
  have h1 := congrArg (fun x : ThreeSphere ↦ (x : Quaternion ℝ).imI) (congrFun hid 1)
  simp only [key, coe_rotPoint_pow, id] at h1
  have hs : Real.sin n = 0 := by simpa [rotQuat] using h1
  obtain ⟨k, hk⟩ := Real.sin_eq_zero_iff.mp hs
  have hk0 : (k : ℝ) ≠ 0 := by
    rintro h0; rw [h0, zero_mul] at hk; exact_mod_cast hn.ne (by exact_mod_cast hk)
  refine irrational_pi ⟨(n : ℚ) / k, ?_⟩
  push_cast
  field_simp
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp5769
