/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerCoinitial

/-!
# Two-coordinate covers from Cantor codes

For each pair of distinct binary sequences take a coordinate where
they differ. These indices applied to a sequence tending downwards
give a cover because there are only countably many finite prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet Function

variable {I J A : Type} [LinearOrder A]

theorem pair_threshold [Uncountable J] [Nonempty A] (e : J ↪ (ℕ → Bool))
    (h : SmallCoinit A) : ∃ t : J → J → A, ∀ x : J → A,
      ∃ i j, i ≠ j ∧ t i j ≤ x i ∧ t i j ≤ x j := by
  classical
  obtain ⟨a, ha⟩ := lower_sequence h
  have hex (i j : J) : ∃ n, i ≠ j → e i n ≠ e j n := by
    by_cases hij : i = j
    · exact ⟨0, fun h ↦ False.elim (h hij)⟩
    by_contra! hn
    exact hij (e.injective (funext fun n ↦ (hn n).2))
  choose d hd using hex
  refine ⟨fun i j ↦ a (d i j), fun x ↦ ?_⟩
  choose n hn using fun i ↦ ha (x i)
  let code (i : J) : Σ k : ℕ, Fin k → Bool := ⟨n i, fun r ↦ e i r.val⟩
  have hf := not_injective_uncountable_countable code
  unfold Injective at hf
  push Not at hf
  obtain ⟨i, j, he, hij⟩ := hf
  have hle : n i ≤ d i j := by
    by_contra! hl
    let bit (p : Σ k : ℕ, Fin k → Bool) :=
      if h : d i j < p.1 then p.2 ⟨d i j, h⟩ else false
    have eq := congrArg Sigma.fst he
    have hj : d i j < n j := hl.trans_eq eq
    exact hd i j hij (by simpa [bit, code, hl, hj] using congrArg bit he)
  have heq : n i = n j := congrArg Sigma.fst he
  exact ⟨i, j, hij, hn i _ hle, hn j _ (heq ▸ hle)⟩

theorem cantor_uncountable : Uncountable (ℕ → Bool) := by
  refine uncountable_iff_forall_not_surjective.mpr fun f hf ↦ ?_
  obtain ⟨n, hn⟩ := hf fun i ↦ !(f i i)
  have he : f n n = !(f n n) := congrFun hn n
  cases h : f n n <;> simp [h] at he

end TopologyByExample.RayPowers
