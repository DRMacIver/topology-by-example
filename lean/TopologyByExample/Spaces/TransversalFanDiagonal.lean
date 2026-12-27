/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanBasic

/-!
# A diagonal transversal through low cutoffs

At some level there is a prefix with a low-cutoff extension
through each successor. Otherwise choose a forbidden successor
each time to build a branch above every cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans

open Set

variable {K : Type} [Nonempty K]

theorem successors (f : (ℕ → K) → ℕ) :
    ∃ n : ℕ, ∃ x : ℕ → K, ∀ a : K, ∃ y : ℕ → K,
      (∀ i < n, y i = x i) ∧ y n = a ∧ f y ≤ n := by
  by_contra! hn
  choose a ha using hn
  let z : ℕ → K := fun _ ↦ Classical.arbitrary K
  let P : ℕ → ℕ → K := Nat.rec z fun n x ↦ Function.update x n (a n x)
  let y : ℕ → K := fun n ↦ a n (P n)
  have h (n : ℕ) : ∀ i < n, y i = P n i := by
    induction n with
    | zero => exact fun i hi ↦ (Nat.not_lt_zero i hi).elim
    | succ n ih =>
      intro i hi
      change y i = Function.update (P n) n (a n (P n)) i
      rcases (Nat.le_of_lt_succ hi).eq_or_lt with he | hl
      · subst i
        rw [Function.update_self]
      rw [Function.update_of_ne hl.ne]
      exact ih i hl
  exact lt_irrefl _ (ha (f y) (P (f y)) y (h (f y)) rfl)

theorem low_transversal (f : (ℕ → K) → ℕ) :
    ∃ (n : ℕ) (g : K → ℕ → K), Function.Injective g ∧ Transversal n (range g) ∧
      ∀ y ∈ range g, f y ≤ n := by
  obtain ⟨n, x, hn⟩ := successors f
  choose g hg he hf using hn
  refine ⟨n, g, fun a b h ↦ (he a).symm.trans ((congrFun h n).trans (he b)), ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact ⟨fun i hi ↦ (hg a i hi).trans (hg b i hi).symm,
      fun h ↦ hab (congrArg g ((he a).symm.trans (h.trans (he b))))⟩
  rintro _ ⟨a, rfl⟩
  exact hf a

end TopologyByExample.TransversalFans
