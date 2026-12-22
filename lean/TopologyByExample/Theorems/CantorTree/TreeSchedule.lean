/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.TreeData
import Mathlib.Data.Nat.Pairing

/-!
# Scheduling requests from a growing countable family

Each stage has countably many requests. Pair a stage with a request index,
using the fact that the pairing function dominates the first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.MetricZFC

/-- Extend any initial state so each request arising along the chain is eventually met. -/
theorem schedule {X : Type} [Preorder X] (x : X) (P : X → Set (X → Prop))
    (hc : ∀ s, (P s).Countable) (he : ∀ s p, p ∈ P s → ∀ t ≥ s, ∃ u ≥ t, p u) :
    ∃ f : ℕ → X, f 0 = x ∧ Monotone f ∧ ∀ n p, p ∈ P (f n) → ∃ m, p (f m) := by
  classical
  choose g hg using fun s ↦ countable_iff_exists_subset_range.mp (hc s)
  have hs (s t : X) (p : X → Prop) : ∃ u ≥ t, s ≤ t → p ∈ P s → p u := by
    by_cases h : s ≤ t ∧ p ∈ P s
    · obtain ⟨u, hu, hp⟩ := he s p h.2 t h.1
      exact ⟨u, hu, fun _ _ ↦ hp⟩
    exact ⟨t, le_rfl, fun hst hp ↦ (h ⟨hst, hp⟩).elim⟩
  choose step hle hstep using hs
  let run : (n : ℕ) → (∀ m, m < n → X) → X
    | 0, _ => x
    | n + 1, past =>
      let s := past (Nat.unpair n).1 (Nat.lt_succ_of_le (Nat.unpair_left_le n))
      step s (past n (Nat.lt_succ_self n)) (g s (Nat.unpair n).2)
  let f := Nat.lt_wfRel.wf.fix run
  have hnext (n : ℕ) : f (n + 1) =
      step (f (Nat.unpair n).1) (f n) (g (f (Nat.unpair n).1) (Nat.unpair n).2) :=
    WellFounded.fix_eq _ _ _
  have hm : Monotone f := monotone_nat_of_le_succ fun n ↦ by rw [hnext]; apply hle
  refine ⟨f, WellFounded.fix_eq _ _ _, hm, ?_⟩
  intro n p hp
  obtain ⟨i, rfl⟩ := hg (f n) hp
  refine ⟨Nat.pair n i + 1, ?_⟩
  rw [hnext, Nat.unpair_pair]
  exact hstep _ _ _ (hm (Nat.left_le_pair n i)) hp

end TopologyByExample.MetricZFC
