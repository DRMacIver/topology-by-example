/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.EqualSlopes
public import TopologyByExample.Spaces.BranchHedgehog.CoverSize

/-!
# Compact tests from first departures after the marker

Use the tails of the first-departure sequences after a fixed
nonzero digit. They lie in one open set missing every tip on
the zero branch. They still meet all nearby branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Binary

theorem marked_not_zero (r : Code) {n : ℕ} (hn : marker + 1 ≤ n) :
    cut (parameter r) n ∉ range (cut zeroBranch) := by
  rintro ⟨k, he⟩
  obtain rfl := length_eq he
  have hp := cut_prefix zeroBranch hn
  rw [he] at hp
  have h := same_digit (prefixes (cut_prefix (parameter r) hn) hp)
  rw [marker_bit] at h
  exact one_ne_zero h

/-- The root and the tips of the first departures from an encoded branch after the marker. -/
def markedTest (r : Code) : Set Space :=
  insert root (range (fun i ↦ exits (encode r) (i + (marker + 1))))

theorem compact_marked (r : Code) : IsCompact (markedTest r) :=
  ((exits_converge (encode r)).comp (tendsto_add_atTop_nat (marker + 1))).isCompact_insert_range

/-- The open set of points whose coordinate along the zero branch is less than one. -/
def window := {x : Space | watch zeroBranch x < 1}

theorem open_window : IsOpen window := isOpen_lt (continuous_watch _) continuous_const

theorem excluded (n : ℕ) : row zeroBranch n ∉ window := (watch_tip zeroBranch n).not_lt

theorem marked_in_window (r : Code) : markedTest r ⊆ window := by
  rintro _ (rfl | ⟨i, rfl⟩)
  · simp [window]
  let n := i + (marker + 1)
  have h : departure (encode r) n ∉ range (cut zeroBranch) := by
    rintro ⟨k, he⟩
    have hk : k = n + 1 := by simpa using congrArg List.length he
    subst k
    have hp := cut_prefix zeroBranch (Nat.le_succ n)
    rw [he] at hp
    exact marked_not_zero r (Nat.le_add_left (marker+1) i)
      ⟨n, prefixes hp (show cut (parameter r) n <+: departure (encode r) n from ⟨_, rfl⟩)⟩
  change along zeroBranch (departure (encode r) n) 1 < 1
  rw [along_off zeroBranch h]
  exact zero_lt_one

theorem contact_above (r : Code) (n : ℕ) :
    ∀ᶠ s in 𝓝 r, s ≠ r → ∃ m ≥ n, row (parameter r) m ∈ markedTest s := by
  filter_upwards [(encoded_continuous.tendsto r).eventually
    (nearby (encode r) (n + marker + 2))] with s hs hn
  obtain ⟨m, hm, k, he⟩ := hs (encoded_injective.ne hn)
  have he' : m = k + 1 := by simpa using congrArg List.length he
  refine ⟨m, by omega, mem_insert_of_mem _ ⟨k - (marker + 1), ?_⟩⟩
  simp only [Nat.sub_add_cancel (show marker + 1 ≤ k by omega)]
  simp [exits, row, parameter, he]

end Binary

end TopologyByExample.BranchHedgehog
