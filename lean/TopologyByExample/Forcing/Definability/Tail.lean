/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Basic

/-!
# Definable predicates with infinitely many constants

In a definable predicate all but finitely many variables can be replaced by constants. A formula
uses only finitely many of them, but it is not necessary to know which ones.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- All but the first `k` variables of a definable predicate may be replaced by constants. -/
theorem DefinablePred.spec_tail {M : Set ZFSet.{u}} {Q : (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred M Q) (k : ℕ) {ν : ℕ → ZFSet.{u}} (hν : ∀ i, ν i ∈ M) :
    DefinablePred M (fun ρ ↦ Q (fun i ↦ if i < k then ρ i else ν (i - k))) := by
  obtain ⟨ψ, σ, hσ, hψ⟩ := hQ
  let f (n : ℕ) : ℕ := if n % 2 = 1 then 2 * (2 * (n / 2) + 1) + 1 else
    if n / 2 < k then n else 2 * (2 * (n / 2 - k)) + 1
  refine ⟨ψ.reindex f, interleave ν σ, interleave_mem hν hσ, fun η hη ↦ ?_⟩
  rw [realize_reindex]
  have he : interleave η (interleave ν σ) ∘ f =
      interleave (fun i ↦ if i < k then η i else ν (i - k)) σ := by
    funext n
    rcases Nat.even_or_odd' n with ⟨i, rfl | rfl⟩
    · by_cases hi : i < k
      · have h : f (2 * i) = 2 * i := by simp only [f]; split_ifs <;> omega
        rw [Function.comp_apply, h, interleave_even, interleave_even, ite_eq_left hi]
      · have h : f (2 * i) = 2 * (2 * (i - k)) + 1 := by simp only [f]; split_ifs <;> omega
        rw [Function.comp_apply, h, interleave_odd, interleave_even, interleave_even,
          ite_eq_right hi]
    · have h : f (2 * i + 1) = 2 * (2 * i + 1) + 1 := by
        simp only [f]; split_ifs <;> omega
      rw [Function.comp_apply, h, interleave_odd, interleave_odd, interleave_odd]
  rw [he, ← hψ _ fun i ↦ ?_]
  split_ifs
  exacts [hη i, hν _]

end TopologyByExample.Forcing
