/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Periodic.Split
import Mathlib.Tactic

/-!
# Turning powers of one coordinate into quaternion products

Use the upper and lower halves for the two factors. Then one of them
is positive real whenever their product is nonzero. This permits an
interpolation from a product in the first coordinate to the quaternion
product without ever passing through the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Resolved.Periodic

open Complex

private theorem sum_pos {a c : ℂ} (h : 0 < (a * c).re)
    (hs : (∃ r : ℝ, 0 < r ∧ a = (r : ℂ)) ∨ ∃ r : ℝ, 0 < r ∧ c = (r : ℂ)) :
    0 < (a + conj c).re := by
  rcases hs with ⟨r, hr, rfl⟩ | ⟨r, hr, rfl⟩
  · simp only [mul_re, ofReal_re, ofReal_im, zero_mul, sub_zero] at h
    simpa using add_pos hr (pos_of_mul_pos_right h hr.le)
  simp only [mul_re, ofReal_re, ofReal_im, mul_zero, sub_zero] at h
  simpa using add_pos (pos_of_mul_pos_left h hr.le) hr

/-- Interpolation in the two coordinates. -/
def bridge (t : unitInterval) (a c w : ℂ) : Pair :=
  (a * c - (t : ℝ) * (w * conj w), mix t 1 (a + conj c) * w)

private theorem bridge_ne (m n : ℕ) {z w : ℂ} (h : (z, w) ≠ (0 : Pair))
    (t : unitInterval) : bridge t (upper z ^ m) (lower z ^ n) w ≠ 0 := by
  intro hb
  have ha : upper z ^ m * lower z ^ n = (t : ℝ) * (w * conj w) :=
    sub_eq_zero.mp (congrArg Prod.fst hb)
  have hc : mix t 1 (upper z ^ m + conj (lower z ^ n)) * w = 0 := congrArg Prod.snd hb
  have hw : w ≠ 0 := by
    intro he
    have hz : z ≠ 0 := fun e ↦ h (Prod.ext e he)
    have hl : lower z ≠ 0 := by simpa using lowerPath_ne hz 1
    exact mul_ne_zero (pow_ne_zero m (upper_ne hz)) (pow_ne_zero n hl) (by simpa [he] using ha)
  rcases t.property.1.eq_or_lt with he | he
  · have ht : t = 0 := Subtype.ext he.symm
    exact hw (by simpa [ht] using hc)
  have hp : 0 < (upper z ^ m * lower z ^ n).re := by
    rw [ha, Complex.mul_conj, ← ofReal_mul, ofReal_re]
    exact mul_pos he (normSq_pos.mpr hw)
  have hs : 0 < (upper z ^ m + conj (lower z ^ n)).re := by
    apply sum_pos hp
    by_cases hz : z = 0
    · subst z
      left
      have hn : (0 : ℂ) ^ m ≠ 0 := by
        intro h₀
        simp [upper, h₀] at hp
      have hm : m = 0 := by_contra fun hm ↦ hn (zero_pow hm)
      exact ⟨1, zero_lt_one, by simp [hm]⟩
    exact split_positive hz m n
  have hn : upper z ^ m + conj (lower z ^ n) ≠ 0 := fun e ↦ hs.ne' (by rw [e]; rfl)
  exact mul_ne_zero (mix_ne one_ne_zero hn (by simpa only [one_mul, conj_re] using hs.le) t) hw hc

variable {X : Type} [TopologicalSpace X] (z w : X → ℂ)
    (hz : Continuous z) (hw : Continuous w) (h : ∀ x, (z x, w x) ≠ (0 : Pair))

include hz hw h

private theorem split_product (m n : ℕ) :
    Moves (fun x ↦ (z x ^ (m + n), w x))
      (fun x ↦ (upper (z x) ^ m * lower (z x) ^ n, w x)) := by
  refine ⟨fun p ↦ (upperPath p.1 (z p.2) ^ m * lowerPath p.1 (z p.2) ^ n, w p.2),
    by unfold lowerPath upperPath; fun_prop, ?_, by simp [pow_add], by simp⟩
  intro t x he
  have hn : z x ≠ 0 := fun e ↦ h x (Prod.ext e (show w x = 0 from congrArg Prod.snd he))
  exact mul_ne_zero (pow_ne_zero m (upperPath_ne hn t)) (pow_ne_zero n (lowerPath_ne hn t))
    (congrArg Prod.fst he)

/-- A power sum in the first coordinate splits into two quaternion factors. -/
theorem powers (m n : ℕ) :
    Moves (fun x ↦ (z x ^ (m + n), w x))
      (fun x ↦ mul (z x ^ m, w x) (z x ^ n, w x)) := by
  refine (split_product z w hz hw h m n).trans ?_
  have a : Moves (fun x ↦ (z x ^ m, w x)) (fun x ↦ (upper (z x) ^ m, w x)) := by
    refine ⟨fun p ↦ (upperPath p.1 (z p.2) ^ m, w p.2), by unfold upperPath; fun_prop,
      ?_, by simp, by simp⟩
    intro t x he
    have hn : z x ≠ 0 := fun e ↦ h x (Prod.ext e (show w x = 0 from congrArg Prod.snd he))
    exact pow_ne_zero m (upperPath_ne hn t) (congrArg Prod.fst he)
  have b : Moves (fun x ↦ (z x ^ n, w x)) (fun x ↦ (lower (z x) ^ n, w x)) := by
    refine ⟨fun p ↦ (lowerPath p.1 (z p.2) ^ n, w p.2),
      by unfold lowerPath upperPath; fun_prop, ?_, by simp, by simp⟩
    intro t x he
    have hn : z x ≠ 0 := fun e ↦ h x (Prod.ext e (show w x = 0 from congrArg Prod.snd he))
    exact pow_ne_zero n (lowerPath_ne hn t) (congrArg Prod.fst he)
  refine Moves.trans ?_ (a.product b).symm
  refine ⟨fun p ↦ bridge p.1 (upper (z p.2) ^ m) (lower (z p.2) ^ n) (w p.2),
    by unfold bridge lower; fun_prop, fun t x ↦ bridge_ne m n (h x) t,
    by simp [bridge], ?_⟩
  intro x
  apply Prod.ext
  · simp [bridge, mul]
  simp [bridge, mul]
  ring

end TopologyByExample.OpenProblems.Resolved.Periodic
