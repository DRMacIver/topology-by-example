/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceApproximation

/-!
# Prescribing a subsequence of the approximating points

Insert a prescribed sequence of points at a strictly increasing
sequence of suitable indices. Each old coordinate is affected
only finitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Filter Function

variable {X I : Type} {B : I → Set X} {A : I → Set ℕ} {S : Set I}

private theorem diagonal (h : Represents B A S) (w : ℕ → X) (F : ℕ → Set I)
    (hf : ∀ k, F k ⊆ S ∧ (F k).Finite) :
    ∃ r : ℕ → ℕ, StrictMono r ∧ ∀ k, Match B A (F k) (r k) (w k) := by
  choose g hg hm using fun k m ↦ h.repeats _ (hf k).1 (hf k).2 (w k) (m + 1)
  let r : ℕ → ℕ := Nat.rec (g 0 0) fun k m ↦ g (k + 1) m
  refine ⟨r, strictMono_nat_of_lt_succ fun k ↦ hg (k + 1) (r k), ?_⟩
  rintro (_ | k)
  · exact hm 0 0
  exact hm (k + 1) (r k)

theorem Represents.prescribe [Nonempty X] (h : Represents B A S)
    (hc : S.Countable) (w : ℕ → X) :
    ∃ (f : ℕ → X) (r : ℕ → ℕ), StrictMono r ∧ (∀ k, f (r k) = w k) ∧
      ∀ i ∈ S, ∀ᶠ n in atTop, n ∈ A i ↔ f n ∈ B i := by
  obtain ⟨F, hm, hf, he⟩ := exhaust hc
  obtain ⟨g, hg⟩ := h.approximation hc
  obtain ⟨r, hr, hp⟩ := diagonal h w F hf
  refine ⟨extend r w g, r, hr, hr.injective.extend_apply w g, fun i hi ↦ ?_⟩
  obtain ⟨k, hk⟩ := he i hi
  filter_upwards [hg i hi, eventually_ge_atTop (r k)] with n hn hkn
  by_cases hn' : ∃ j, r j = n
  · obtain ⟨j, rfl⟩ := hn'
    rw [hr.injective.extend_apply]
    exact hp j i (hm (hr.le_iff_le.mp hkn) hk)
  rw [extend_apply' _ _ _ hn']
  exact hn

end TopologyByExample.MooreTraces
