/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Words
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Constructions

/-!
# First departures from a binary branch

For a binary sequence use the words which first disagree with
it in their last digit. They eventually avoid every fixed
branch, but an arbitrarily long one lies on the given sequence
when the reference branch is nearby and different.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Binary

/-- Infinite binary sequences. -/
abbrev Code := ℕ → Bool

/-- A binary sequence as a branch with digits zero and one. -/
def digits (r : Code) : Branch := fun n ↦ (r n).toNat

/-- The word of length `n + 1` which first disagrees with `r` in its last digit. -/
def departure (r : Code) (n : ℕ) : Word :=
  cut (digits r) n ++ [(!r n).toNat]

@[simp] theorem departure_length (r : Code) (n : ℕ) :
    (departure r n).length = n + 1 := by simp [departure]

theorem misses (r : Code) (h : Branch) :
    ∀ᶠ n in atTop, departure r n ∉ range (cut h) := by
  by_cases hr : digits r = h
  · subst h
    refine Eventually.of_forall fun n ↦ ?_
    rintro ⟨m, he⟩
    have hm : m = n + 1 := by simpa using congrArg List.length he
    subst m
    have hh := congrArg List.getLast? he
    cases ht : r n <;> simp [cut, digits, departure, ht] at hh
  filter_upwards [almost_disjoint hr] with n hn
  rintro ⟨m, he⟩
  have hm : m = n + 1 := by simpa using congrArg List.length he
  subst m
  exact hn ⟨n, prefixes (he ▸ cut_prefix h (Nat.le_succ n)) ⟨_, rfl⟩⟩

theorem same_prefix (r h : Code) (m : ℕ) (he : ∀ i < m, r i = h i) :
    cut (digits r) m = cut (digits h) m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [cut, cut, ih (fun i hi ↦ he i (Nat.lt_succ_of_lt hi))]
    simp [digits, he m m.lt_succ_self]

theorem nearby (h : Code) (n : ℕ) :
    ∀ᶠ r in 𝓝 h, r ≠ h → ∃ m ≥ n, ∃ k, cut (digits h) m = departure r k := by
  have he : ∀ᶠ r in 𝓝 h, ∀ i ∈ Iio n, r i = h i :=
    (eventually_all_finite (finite_Iio n)).mpr fun i _ ↦
      (continuous_apply i).continuousAt (isOpen_discrete {h i} |>.mem_nhds rfl)
  filter_upwards [he] with r hr hn
  classical
  have hd := Function.ne_iff.mp hn
  let k := Nat.find hd
  have hk : r k ≠ h k := Nat.find_spec hd
  have hi : n ≤ k := le_of_not_gt (fun hlt ↦ hk (hr k hlt))
  have hp := same_prefix r h k (fun i hlt ↦ not_ne_iff.mp (Nat.find_min hd hlt))
  have hf : (h k).toNat = (!r k).toNat := by
    cases hx : r k <;> cases hy : h k <;> simp [hx, hy] at hk ⊢
  exact ⟨k + 1, hi.trans k.le_succ, k, by rw [departure, hp, cut]; simp [digits, hf]⟩

end Binary

end TopologyByExample.BranchHedgehog
