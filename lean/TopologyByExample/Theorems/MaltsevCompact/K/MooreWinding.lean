/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Moore
import Mathlib.Analysis.Complex.CoveringMap
import Mathlib.Topology.Homotopy.Lifting

/-!
# The winding obstruction at the top of the Moore cylinder

A nonvanishing determinant on the cylinder with constant lower
boundary admits a logarithm. It cannot transform at the upper boundary
by the standard nontrivial character of the cyclic group of order seven.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

theorem log_top (f : I × Circle → ℂ) (hf : Continuous f) (hn : ∀ p, f p ≠ 0)
    (h₀ : ∀ z, f (0, z) = f (0, 1)) :
    ∃ l : Circle → ℂ, Continuous l ∧ ∀ z, Complex.exp (l z) = f (1, z) := by
  let F : C(I × Circle, {z : ℂ // z ≠ 0}) := ⟨fun p ↦ ⟨f p, hn p⟩, hf.subtype_mk _⟩
  let L : C(Circle, ℂ) := ContinuousMap.const _ (Complex.log (f (0, 1)))
  have he (a : Circle) : F (0, a) =
      (⟨Complex.exp (L a), Complex.exp_ne_zero _⟩ : {z : ℂ // z ≠ 0}) :=
    Subtype.ext ((h₀ a).trans (Complex.exp_log (hn _)).symm)
  let H := Complex.isCoveringMap_exp.liftHomotopy F L he
  refine ⟨fun z ↦ H (1, z), H.continuous.comp (continuous_const.prodMk continuous_id),
    fun z ↦ ?_⟩
  exact congrArg Subtype.val (congrFun
    (Complex.isCoveringMap_exp.liftHomotopy_lifts F L he) (1, z))

theorem log_invariant (l : Circle → ℂ) (hl : Continuous l) (d : D)
    (he : ∀ z, Complex.exp (l (phase d * z)) = (phase d : ℂ) * Complex.exp (l z)) :
    phase d = 1 := by
  let k : Circle → ℂ := fun z ↦ l (phase d * z) - l z
  have hk : Continuous k := (hl.comp (continuous_const.mul continuous_id)).sub hl
  have h (z) : Complex.exp (k z) = (phase d : ℂ) := by
    unfold k
    rw [Complex.exp_sub, he, mul_div_cancel_right₀ _ (Complex.exp_ne_zero _)]
  have hk' (z : Circle) : l (phase d * z) - l z = k 1 :=
    Complex.isCoveringMap_exp.const_of_comp hk
      (fun x y ↦ Subtype.ext ((h x).trans (h y).symm)) z 1
  have hp (n : ℕ) : l (phase d ^ n) - l 1 = n • k 1 := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ',← sub_add_sub_cancel _ (l (phase d ^ n)), hk', ih, succ_nsmul, add_comm]
  have h₇ := hp 7
  rw [Cyc.power, sub_self,← Nat.cast_smul_eq_nsmul ℂ] at h₇
  have hu : k 1 = 0 := (smul_eq_zero.mp h₇.symm).resolve_left (by norm_num)
  apply Subtype.ext
  rw [← h 1, hu, Complex.exp_zero, Circle.coe_one]

theorem winding_obstruction (f : I × Circle → ℂ) (hf : Continuous f) (hn : ∀ p, f p ≠ 0)
    (h₀ : ∀ z, f (0, z) = f (0, 1))
    (h₁ : ∀ d z, f (1, phase d * z) = (phase d : ℂ) * f (1, z)) : False := by
  obtain ⟨l, hl, he⟩ := log_top f hf hn h₀
  have h := log_invariant l hl (Cyc.gen 7) (fun z ↦ by rw [he, he, h₁])
  exact absurd (Cyc.distinguishes (m := 7) (i := 1) (j := 0)
    (by decide) (by decide) (by simpa using h)) (by decide)

end Moore

end TopologyByExample.MaltsevCompact.K
