/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMemory.Schedule
public import TopologyByExample.Theorems.AlphaChoice.Supports

/-!
# Reading finite histories from a schedule

One finite history suffices to refine a given neighbourhood on any
prescribed support. When the history is drawn from a countable family
of countable lists, it can be coded by a list of pairs of integers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Memory

open Choice Games

variable {X : Type*} {R : ℕ → ℕ → Prop}

/-- The values observed in a family of countable lists at times in T. -/
def support (a : ℕ → ℕ → X) (T : Set ℕ) := {z | ∃ i ∈ T, z ∈ range (a i)}

/-- Reconstruct a history from a list of addresses, filling in a fixed
point where the schedule hides the earlier move. -/
noncomputable def read (x : X) (R : ℕ → ℕ → Prop) (n : ℕ) (a : ℕ → ℕ → X)
    (l : List (ℕ × ℕ)) : List X := by
  classical
  exact l.map fun p ↦ if p.1 < n ∧ R p.1 n then a p.1 p.2 else x

/-- Reading a history uses only the specified past, even when an
address names a future move. -/
theorem read_eq (x : X) (n : ℕ) {a b : ℕ → ℕ → X}
    (h : ∀ i < n, R i n → a i = b i) (l : List (ℕ × ℕ)) :
    read x R n a l = read x R n b l := by
  unfold read
  apply List.map_congr_left
  intro p _
  split
  · next he => rw [h _ he.1 he.2]
  · rfl

/-- Along a clique the same finite list from its support can be read
correctly at all sufficiently late times. -/
theorem restore (x : X) {T : Set ℕ} (ht : ∀ i ∈ T, ∀ j ∈ T, i < j → R i j)
    (a : ℕ → ℕ → X) (l : List (support a T)) :
    ∃ p : List (ℕ × ℕ), ∀ᶠ n in atTop, n ∈ T → read x R n a p = l.map Subtype.val := by
  have he (z : support a T) : ∃ i ∈ T, ∃ m, a i m = z.val := z.property
  choose i hi m hm using he
  refine ⟨l.map fun z ↦ (i z, m z), ?_⟩
  have h : ∀ᶠ n in atTop, ∀ z ∈ l, i z < n :=
    (eventually_all_finite l.finite_toSet).mpr fun z _ ↦ eventually_gt_atTop _
  filter_upwards [h] with n hn hn'
  unfold read
  rw [List.map_map]
  refine List.map_congr_left fun z hz ↦ ?_
  simp only [comp_apply, ite_eq_left (show i z < n ∧ R (i z) n from
    ⟨hn z hz, ht _ (hi z) n hn' (hn z hz)⟩), hm]

end TopologyByExample.Alpha.Memory
