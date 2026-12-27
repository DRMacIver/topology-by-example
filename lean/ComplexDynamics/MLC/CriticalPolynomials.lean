/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Return

public section

/-!
# Finiteness of the critical parameters of a given period

These polynomial lemmas from `TnCC`, `LitC` and `MilSC` are also useful for
studying accumulation of centres independently of the tuning maps.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set

namespace MLC

/-- Different positive or zero times give different parameter polynomials. -/
theorem Zpoly_sub_ne_zero {m l : ℕ} (h : l < m) : Zpoly m - Zpoly l ≠ 0 := by
  obtain ⟨a, a0, a1⟩ : ∃ a : ℕ → ℕ, a 0 = 0 ∧ ∀ k, a (k + 1) = a k ^ 2 + 2 := ⟨fun k => Nat.rec 0 (fun _ x => x ^ 2 + 2) k, rfl, fun _ => rfl⟩
  have ha : ∀ k, (f 2)^[k] 0 = ((a k : ℕ) : ℂ) := fun k => by
    induction k with
    | zero => simp [a0]
    | succ k ih => rw [Function.iterate_succ_apply', ih, a1]; simp [f]
  have hm : StrictMono a := strictMono_nat_of_lt_succ fun k => by rw [a1]; nlinarith [Nat.le_self_pow two_ne_zero (a k)]
  intro e
  have h1 := congrArg (Polynomial.eval 2) e
  rw [Polynomial.eval_sub, eval_Zpoly, eval_Zpoly, ha, ha, Polynomial.eval_zero, sub_eq_zero] at h1
  exact (hm h).ne' (by exact_mod_cast h1)

/-- For fixed distinct times, only finitely many parameters give
equal critical iterates at those times. -/
theorem critical_coincidences_finite {m l : ℕ} (h : l < m) :
    {c : ℂ | (f c)^[m] 0 = (f c)^[l] 0}.Finite := by
  have hne := Zpoly_sub_ne_zero h
  refine ((Zpoly m - Zpoly l).roots.toFinset.finite_toSet).subset fun c hc => ?_
  simp only [Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_roots hne, Polynomial.IsRoot.def, Polynomial.eval_sub, eval_Zpoly]
  exact sub_eq_zero.2 hc

/-- The critical orbit polynomial at any positive time is nonzero. -/
lemma Lit.Zpoly_ne {p : ℕ} (hp : 1 ≤ p) : Zpoly p ≠ 0 := by
  have h := Zpoly_sub_ne_zero (m := p) (l := 0) hp
  rwa [show Zpoly 0 = 0 from rfl, sub_zero] at h

/-- The centres with a given return time form a finite set. -/
lemma MilS.centers_finite {p : ℕ} (hp : 1 ≤ p) : {c : ℂ | (f c)^[p] 0 = 0}.Finite :=
  critical_coincidences_finite (m := p) (l := 0) hp

end MLC
