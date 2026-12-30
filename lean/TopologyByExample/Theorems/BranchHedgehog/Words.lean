/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.Infix
public import Mathlib.Logic.Equiv.List
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Topology.Defs.Basic

/-!
# A countable tree with almost disjoint branches

Use one arm for each finite word of natural numbers. A branch
records an infinite sequence one entry at a time. Distinct
branches meet in finitely many words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

/-- Finite words of natural numbers. -/
abbrev Word := List ℕ
/-- Infinite sequences of natural numbers. -/
abbrev Branch := ℕ → ℕ

/-- Read the first n digits of a branch. -/
def cut (h : Branch) : ℕ → Word
  | 0 => []
  | n + 1 => cut h n ++ [h n]

@[simp] theorem cut_length (h : Branch) (n : ℕ) : (cut h n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [cut, ih]

theorem cut_prefix (h : Branch) {m n : ℕ} (hm : m ≤ n) :
    cut h m <+: cut h n := by
  induction n, hm using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ n _ ih => exact ih.trans ⟨[h n], rfl⟩

theorem cut_injective (h : Branch) : Injective (cut h) := by
  intro m n e
  simpa using congrArg List.length e

theorem length_eq {h g : Branch} {m n : ℕ} (e : cut h m = cut g n) :
    m = n := by simpa using congrArg List.length e

theorem prefixes {h g : Branch} {n : ℕ} {w : Word}
    (hp : cut h n <+: w) (hq : cut g n <+: w) : cut h n = cut g n := by
  have hh := List.prefix_iff_eq_take.mp hp
  have hg := List.prefix_iff_eq_take.mp hq
  rw [cut_length] at hh hg
  exact hh.trans hg.symm

theorem same_digit {h g : Branch} {k : ℕ} (he : cut h (k + 1) = cut g (k + 1)) :
    h k = g k := by
  simpa [cut] using congrArg List.getLast? he

/-- Eventually a branch misses every fixed different branch. -/
theorem almost_disjoint {h g : Branch} (hn : h ≠ g) :
    ∀ᶠ k in atTop, cut h k ∉ range (cut g) := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hn
  filter_upwards [eventually_ge_atTop (i + 1)] with k hk
  rintro ⟨j, he⟩
  obtain rfl := length_eq he
  have ht := cut_prefix g hk
  rw [he] at ht
  exact hi (same_digit (prefixes (cut_prefix h hk) ht))

/-- Distinct arms can prescribe distinct digits of a branch. -/
def number : Word → ℕ := Classical.choose (Countable.exists_injective_nat Word)

theorem number_injective : Injective number :=
  Classical.choose_spec (Countable.exists_injective_nat Word)

/-- The digit of a branch reserved for a given word. -/
def reading (h : Branch) (w : Word) := h (number w)

theorem schedule (k : Word → ℕ) : ∃ h : Branch, ∀ w, reading h w = k w :=
  ⟨extend number k (fun _ ↦ 0), fun w ↦ number_injective.extend_apply _ _ w⟩

end TopologyByExample.BranchHedgehog
