/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.WordTest
public import TopologyByExample.Theorems.Banach.Universal.HolderAction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Hölder control on differences of Lipschitz tests

When a 1-Lipschitz function moves by at most 1/t² under an isometric
translation, its difference multiplied by t has square-root modulus
with constant two. After shifting and rescaling it belongs to the same
compact space of tests as the original function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set
open scoped Pointwise

namespace TopologyByExample.Banach

variable {G : Type*} [Group G] [MetricSpace G]

/-- A scaled difference represented by another element of the Hölder cube. -/
def HasHolderDifference (f : holderCube (G × ℕ)) (g : G) (t : ℝ) : Prop :=
  ∃ u : holderCube (G × ℕ), ∀ x : G,
    t * (f.val (x * g⁻¹, 0) - f.val (x, 0)) = 2 * u.val (x, 0) - 1

/-- A pair of complementary one-sided bounds implies a square-root modulus. -/
theorem le_sqrt_of_mul_bounds {a t d : ℝ} (hd : 0 ≤ d)
    (ha : a ≤ t * d) (hb : t * a ≤ 1) : a ≤ √d := by
  by_cases hn : a ≤ 0
  · exact hn.trans (Real.sqrt_nonneg _)
  have h := mul_le_mul_of_nonneg_right ha (not_le.mp hn).le
  have hs : a ^ 2 ≤ d := calc
    _ ≤ t * d * a := by simpa only [sq] using h
    _ = d * (t * a) := by ring
    _ ≤ d := mul_le_of_le_one_right hd hb
  exact (Real.le_sqrt (not_le.mp hn).le hd).mpr hs

/-- The scaled difference of a Lipschitz function with small displacement
has a uniform square-root modulus. -/
theorem exists_scaled_holder (hd : ∀ x y z : G, dist (x * z) (y * z) = dist x y)
    (F : G → ℝ) (hl : ∀ x y, F x - F y ≤ dist x y)
    (g : G) {t : ℝ} (ht : 1 ≤ t)
    (hu : ∀ x, t ^ 2 * (F (x * g⁻¹) - F x) ≤ 1)
    (hv : ∀ x, t ^ 2 * (F x - F (x * g⁻¹)) ≤ 1) :
    ∃ u : holderCube (G × ℕ), ∀ x, t * (F (x * g⁻¹) - F x) = 2 * u.val (x, 0) - 1 := by
  let D (x : G) := t * (F (x * g⁻¹) - F x)
  have ht' := zero_lt_one.trans_le ht
  have hu' (x : G) : t * D x ≤ 1 := by unfold D; rw [← mul_assoc, ← sq]; exact hu x
  have hv' (x : G) : -1 ≤ t * D x := by unfold D; linarith [hv x]
  refine ⟨⟨fun p ↦ (D p.1 + 1) / 2, fun x ↦ ?_, fun x y ↦ ?_⟩, fun x ↦ ?_⟩
  · have hh : -1 ≤ D x.1 := le_of_mul_le_mul_left (by linarith [hv' x.1]) ht'
    have hk : D x.1 ≤ 1 := le_of_mul_le_mul_left (by linarith [hu' x.1]) ht'
    exact ⟨by linarith, by linarith⟩
  · refine le_sqrt_of_mul_bounds (t := t) dist_nonneg ?_ ?_
    · have h₁ := hl (x.1 * g⁻¹) (y.1 * g⁻¹)
      rw [hd] at h₁
      have h₂ : dist x.1 y.1 ≤ dist x y := le_max_left _ _
      have h₃ : F y.1 - F x.1 ≤ dist x.1 y.1 := (hl _ _).trans_eq (dist_comm _ _)
      have h₄ := mul_le_mul_of_nonneg_left (h₁.trans h₂) ht'.le
      have h₅ := mul_le_mul_of_nonneg_left (h₃.trans h₂) ht'.le
      unfold D
      linarith
    · linarith [hu' x.1, hv' y.1]
  · ring

/-- A finite collection of translations has a common test with scaled
differences in the Hölder cube and large values away from the word ball. -/
theorem exists_holder_test [DecidableEq G]
    (hd : ∀ x y z : G, dist (x * z) (y * z) = dist x y)
    (hb : ∀ x y : G, dist x y ≤ 1) (S : Finset G) (h₁ : 1 ∈ S) (n : ℕ) (hn : 0 < n) :
    ∃ f : holderCube (G × ℕ), f.val (1, 0) = 0 ∧
      (∀ g ∈ S, g⁻¹ ∈ S → HasHolderDifference f g (n ^ 3)) ∧
      ∀ x (r : ℝ), (∀ w ∈ S ^ (n ^ 6), r ≤ dist x w) → r ≤ f.val (x, 0) := by
  obtain ⟨F, hF, hB, hL, hU, hW⟩ := exists_word_test hd hb S h₁ (pow_pos hn 6)
  have hc : HasSqrtModulus (fun x : G × ℕ ↦ F x.1) := by
    intro x y
    refine (hL _ _).trans ((Real.le_sqrt dist_nonneg dist_nonneg).mpr ?_)
    rw [sq]
    exact (mul_le_of_le_one_right dist_nonneg (hb _ _)).trans (le_max_left _ _)
  refine ⟨⟨fun x ↦ F x.1, fun x ↦ hB x.1, hc⟩, hF, fun g hg hi ↦ ?_, hW⟩
  have ht : 1 ≤ (n : ℝ) ^ 3 := one_le_pow₀ (by exact_mod_cast hn)
  have he (a : ℝ) (ha : a ≤ 1 / (↑(n ^ 6 : ℕ) : ℝ)) : ((n : ℝ) ^ 3) ^ 2 * a ≤ 1 := by
    rw [← pow_mul, mul_comm]
    push_cast at ha
    exact (le_div_iff₀ (by positivity)).mp ha
  refine exists_scaled_holder hd F hL g ht (fun x ↦ he _ (hU _ hi _)) fun x ↦ he _ ?_
  simpa using hU g hg (x * g⁻¹)

end TopologyByExample.Banach
