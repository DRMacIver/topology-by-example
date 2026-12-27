/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Rationalize

/-!
# Clearing denominators at one character

Choose a multiple of each basis vector in the original group. After killing those elements,
every element of the original group has finite order in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

variable {A J : Type} [AddCommGroup A] {ι : A →+ J →₀ ℚ} {a : J → A} {m : J → ℕ}

theorem clear_denominators {D : Type} [AddCommGroup D]
    (hm : ∀ i, 0 < m i) (ha : ∀ i, ι (a i) = m i • Finsupp.single i 1) (v : J →₀ ℚ) :
    ∃ (b : A) (n : ℕ), 0 < n ∧ ι b = n • v ∧ ∀ f : A →+ D, (∀ j, f (a j) = 0) → f b = 0 := by
  induction v using Finsupp.induction_linear with
  | zero => exact ⟨0, 1, by simp⟩
  | add x y hx hy =>
    obtain ⟨b, r, hr, hb, fb⟩ := hx
    obtain ⟨c, s, hs, hc, fc⟩ := hy
    refine ⟨s • b + r • c, r * s, mul_pos hr hs, ?_, ?_⟩
    · rw [map_add, map_nsmul, map_nsmul, hb, hc, ← mul_smul, ← mul_smul, smul_add, mul_comm s]
    intro f hf
    rw [map_add, map_nsmul, map_nsmul, fb f hf, fc f hf, smul_zero, smul_zero, add_zero]
  | single i q =>
    refine ⟨q.num • a i, m i * q.den, mul_pos (hm i) q.den_pos, ?_, ?_⟩
    · have hq := (div_eq_iff (Nat.cast_ne_zero.mpr q.den_ne_zero)).mp q.num_div_den
      rw [map_zsmul, ha, Finsupp.smul_single, Finsupp.smul_single, Finsupp.smul_single,
        zsmul_eq_mul, nsmul_eq_mul, nsmul_eq_mul, Nat.cast_mul, hq]
      congr 1
      ring
    intro f hf
    rw [map_zsmul, hf, smul_zero]

theorem kill_character {D : Type} [AddCommGroup D] (hr : Rationalizes ι)
    (hm : ∀ i, 0 < m i) (ha : ∀ i, ι (a i) = m i • Finsupp.single i 1) (b : A) :
    ∃ n : ℕ, 0 < n ∧ ∀ f : A →+ D, (∀ j, f (a j) = 0) → n • f b = 0 := by
  obtain ⟨c, r, hr', hc, h⟩ := clear_denominators (D := D) hm ha (ι b)
  obtain ⟨s, hs, hs'⟩ := hr.torsion (r • b - c) (by rw [map_sub, map_nsmul, hc, sub_self])
  refine ⟨s * r, mul_pos hs hr', fun f hf ↦ ?_⟩
  have := congrArg f hs'
  rwa [map_nsmul, map_sub, map_nsmul, h f hf, sub_zero, map_zero, ← mul_smul] at this

end TopologyByExample.MinimalPowers
