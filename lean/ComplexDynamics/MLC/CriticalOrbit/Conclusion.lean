/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.ReturnModels

@[expose] public section

/-! # CriticalOrbit, Conclusion

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

open MLC.Cusp

/-- The hypothesis `Hyp` is satisfiable: `c = -11/16`, the cycle `-1/2 ± i/4` of period two, `μ = 5/4`, `L = 1`. -/
example : MLC.Crit.Hyp (1 / 4) 1 (1 / 2) (-11 / 16) 2 (fun i => if i % 2 = 0 then ⟨-1 / 2, 1 / 4⟩ else ⟨-1 / 2, -1 / 4⟩) := by
  set b : ℕ → ℂ := fun i => if i % 2 = 0 then ⟨-1 / 2, 1 / 4⟩ else ⟨-1 / 2, -1 / 4⟩ with hb
  have b0 : b 0 = ⟨-1 / 2, 1 / 4⟩ := rfl
  have b1 : b 1 = ⟨-1 / 2, -1 / 4⟩ := rfl
  have h2 : ∀ i, b i = b 0 ∧ b (i + 1) = b 1 ∨ b i = b 1 ∧ b (i + 1) = b 0 := fun i => by
    rcases Nat.mod_two_eq_zero_or_one i with h | h
    · left; simp [hb, h, Nat.add_mod]
    · right; simp [hb, h, Nat.add_mod]
  have h01 : b 0 ≠ b 1 := by rw [b0, b1]; intro h; have := congrArg Complex.im h; norm_num at this
  have hn : ‖b 1‖ = ‖b 0‖ := by
    rw [b0, b1, Complex.norm_def, Complex.norm_def]; congr 1; simp [Complex.normSq_apply]; norm_num
  have hm : mult 2 b = 5 / 4 := by
    rw [mult, Finset.prod_range_succ, Finset.prod_range_one, b0, b1]; apply Complex.ext <;> simp <;> norm_num
  refine ⟨⟨two_pos, fun i => ?_, fun i => by simp [hb], ?_⟩, le_rfl, ⟨‖b 0‖, ⟨?_, fun i => ?_, ⟨1, one_pos, one_lt_two, hn⟩,
    fun j h0 hj => ?_⟩, by rw [one_mul]⟩, ?_, ?_⟩
  · rcases h2 i with ⟨h, h'⟩ | ⟨h, h'⟩ <;> rw [h, h', b0, b1] <;> apply Complex.ext <;> simp [pow_two] <;> norm_num
  · intro i hi j hj h
    have hi : i < 2 := hi
    have hj : j < 2 := hj
    interval_cases i <;> interval_cases j
    exacts [rfl, absurd h h01, absurd h.symm h01, rfl]
  · rw [b0]; intro h; have := congrArg Complex.re h; norm_num at this
  · rcases h2 i with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h]
    exact hn.ge
  · rw [show j = 1 by omega, hn]
  · rw [hm]; norm_num
  · rw [hm]; norm_num

end
