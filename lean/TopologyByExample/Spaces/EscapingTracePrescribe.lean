/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceModels

/-!
# Prescribing repeated patterns away from assigned sets

Use an increasing sequence to install desired values at fresh integer
indices, without disturbing eventual agreement on earlier coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces Function

variable {X I : Type} {B : I → Set X} {A F : I → Set ℕ}
  {p : I → Ultrafilter X} {D : Set I}

theorem increasing_choice {P : ℕ → ℕ → Prop}
    (h : ∀ k m, ∃ n ≥ m, P k n) :
    ∃ r : ℕ → ℕ, StrictMono r ∧ ∀ k, P k (r k) := by
  choose g hg hp using fun k m ↦ h k (m + 1)
  let r : ℕ → ℕ := Nat.rec (g 0 0) fun k m ↦ g (k + 1) m
  refine ⟨r, strictMono_nat_of_lt_succ fun k ↦ hg (k + 1) (r k), ?_⟩
  rintro (_ | k)
  · exact hp 0 0
  exact hp (k + 1) (r k)

theorem Aligned.prescribe [Nonempty X] (h : Aligned B A F p D D)
    (hc : D.Countable) (U : Set X) (w : ℕ → X) :
    ∃ (f : ℕ → X) (r : ℕ → ℕ), StrictMono r ∧ (∀ k, f (r k) = w k) ∧
      (∀ i ∈ D, ∀ᶠ n in atTop, Suits B A F p U {i} n (f n)) ∧
      ∀ i ∈ D, ∀ᶠ k in atTop, r k ∉ F i := by
  classical
  obtain ⟨T, hm, ht, he⟩ := exhaust hc
  let P (n k : ℕ) := ∃ x, Suits B A F p U (T k) n x
  have aux (n : ℕ) : ∃ y, ∀ k ≤ n, P n k → Suits B A F p U (T k) n y := by
    by_cases hp : P n (Nat.findGreatest (P n) n)
    · obtain ⟨y, hy⟩ := hp
      exact ⟨y, fun k hkn hk ↦ hy.mono (hm (Nat.le_findGreatest hkn hk))⟩
    exact ⟨Classical.arbitrary X, fun k hkn hk ↦ (hp (Nat.findGreatest_spec hkn hk)).elim⟩
  choose g hg using aux
  obtain ⟨r, hr, hp⟩ := increasing_choice fun k m ↦
    h.repeats _ (ht k).1 (ht k).2 _ (ht k).1 (ht k).2 (w k) m
  refine ⟨extend r w g, r, hr, hr.injective.extend_apply w g, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨k, hk⟩ := he i hi
    filter_upwards [eventually_ge_atTop (r k), h.suits U _ (ht k).1 (ht k).2] with n hn hs
    by_cases ha : ∃ j, r j = n
    · obtain ⟨j, rfl⟩ := ha
      rw [hr.injective.extend_apply]
      have hj : {i} ⊆ T j := singleton_subset_iff.mpr (hm (hr.le_iff_le.mp hn) hk)
      exact ⟨(hp j).1.mono hj, fun l hl h' ↦ ((hp j).2 l (hj hl) h').elim⟩
    rw [extend_apply' _ _ _ ha]
    exact (hg n k ((hr.id_le k).trans hn) hs).mono (singleton_subset_iff.mpr hk)
  obtain ⟨k, hk⟩ := he i hi
  exact (eventually_ge_atTop k).mono fun j hj ↦ (hp j).2 i (hm hj hk)

end TopologyByExample.EscapingTraces
