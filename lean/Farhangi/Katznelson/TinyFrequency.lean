/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module
public import NilBohr.AlweissFrequencies

@[expose] public section
noncomputable section
namespace NilBohr.Alweiss
open Finset

/-- A generator of a specified torus, as close to zero as desired. -/
theorem tiny_frequency {ε : ℝ} (hε : 0 < ε) (N : ℕ) :
    ∃ t : Prefix, t.len = N ∧ (∀ j, j < t.len → |t.freq j| < ε) ∧
      IndependentTail emptyPrefix t := by
  induction N with
  | zero =>
    exact ⟨emptyPrefix,rfl,fun _ h => (Nat.not_lt_zero _ h).elim,
      fun _ _ _ _ _ h => (Nat.not_lt_zero _ h).elim⟩
  | succ N ih =>
    obtain ⟨t,htlen,hs,hind⟩ := ih
    obtain ⟨x, hx, hfresh⟩ := fresh_frequency t hε
    let u : Prefix := ⟨t.len + 1, t.cut, fun j => if j < t.len then t.freq j else x⟩
    have hagree (j : ℕ) (hj : j < t.len) : u.freq j = t.freq j := ite_eq_left hj
    have hlast : u.freq t.len = x := ite_eq_right (lt_irrefl _)
    have hlen : u.len = t.len + 1 := rfl
    refine ⟨u, ?_, ?_, ?_⟩
    · rw [hlen,htlen]
    · intro j hj
      by_cases hjt : j < t.len
      · rw [hagree j hjt]
        exact hs j hjt
      · rw [show j = t.len by omega, hlast,abs_of_pos hx.1]
        exact hx.2
    · intro w z he j hj hu
      rw [hlen, sum_range_succ, hlast] at he
      have hsum : (∑ i ∈ range t.len, (w i : ℝ) * u.freq i) =
          ∑ i ∈ range t.len, (w i : ℝ) * t.freq i :=
        sum_congr rfl (fun i hi => by rw [hagree i (mem_range.mp hi)])
      rw [hsum] at he
      have hk := hfresh w z (w t.len) he
      by_cases hjt : j < t.len
      · rw [hk, Int.cast_zero, zero_mul, add_zero] at he
        exact hind w z he j hj hjt
      · rwa [show j = t.len by omega]

end NilBohr.Alweiss
end
