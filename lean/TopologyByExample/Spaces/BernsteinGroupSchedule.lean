/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupStep
public import Mathlib.Data.Nat.Pairing

/-!
# Both sides of the increasing enumeration

List each subgroup as soon as it arises. If its stage is i, the j-th
point of its list is requested as input at step 2 pair(i,j) and as
output at the following step. Neither request precedes stage i.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

namespace Stage

variable {A : Task} {i j : ℕ}

/-- Every stage comes with a full enumeration of its current subgroup. -/
noncomputable def list (p : Stage A i) : ℕ → ℝ :=
  (p.ok.1.exists_eq_range ⟨0, p.ok.2.1.zero⟩).choose

theorem list_range (p : Stage A i) : p.X = range p.list :=
  (p.ok.1.exists_eq_range ⟨0, p.ok.2.1.zero⟩).choose_spec

theorem list_mem (p : Stage A i) (j : ℕ) : p.list j ∈ p.X := by
  rw [p.list_range]
  exact mem_range_self _

private def row (n : ℕ) : ℕ := (Nat.unpair (n / 2)).1

private def col (n : ℕ) : ℕ := (Nat.unpair (n / 2)).2

private def side (n : ℕ) : Bool := decide (n % 2 = 1)

private theorem row_le (n : ℕ) : row n ≤ n :=
  (Nat.unpair_left_le _).trans (Nat.div_le_self _ _)

private theorem decode (b : Bool) (i j : ℕ) :
    ∃ n, row n = i ∧ col n = j ∧ side n = b := by
  cases b
  · refine ⟨2 * Nat.pair i j, ?_⟩
    simp [row, col, side]
  · refine ⟨2 * Nat.pair i j + 1, ?_⟩
    have h : (2 * Nat.pair i j + 1) / 2 = Nat.pair i j := by omega
    simp [row, col, side, h, Nat.add_mod]

private noncomputable def takeStep (p : Stage A 0) :
    ∀ n, (∀ i, i < n → Stage A i) → Stage A n
  | 0, _ => p
  | n + 1, f =>
    let q := f n (Nat.lt_succ_self n)
    let r := f (row n) (Nat.lt_succ_of_le (row_le n))
    (q.perform (side n) (r.list (col n))).choose

/-- A sequence of finite interpolations covering each current
subgroup on both sides of the record. -/
theorem schedule (p : Stage A 0) :
    ∃ s : ∀ n, Stage A n, s 0 = p ∧ (∀ n, Next (s n) (s (n + 1))) ∧
      (∀ i j, i ≤ j → Keeps (s i) (s j)) ∧
      ∀ i x, x ∈ (s i).X → ∀ b : Bool, ∃ n, (s n).Covers b x := by
  let s := wellFounded_lt.fix (C := Stage A) (takeStep p)
  have hs (n : ℕ) : s n = takeStep p n (fun i _ ↦ s i) :=
    WellFounded.fix_eq wellFounded_lt (C := Stage A) (takeStep p) n
  have h (n : ℕ) : Next (s n) (s (n + 1)) ∧
      ((s (row n)).list (col n) ∈ (s n).X →
        (s (n + 1)).Covers (side n) ((s (row n)).list (col n))) := by
    rw [hs (n + 1)]
    exact ((s n).perform (side n) ((s (row n)).list (col n))).choose_spec
  have hm (i j : ℕ) (hij : i ≤ j) : Keeps (s i) (s j) := by
    induction j, hij using Nat.le_induction with
    | base => exact ⟨Subset.rfl, Subset.rfl, fun _ _ ↦ rfl⟩
    | succ n _ ih => exact ih.trans (h n).1.1
  refine ⟨s, hs 0, fun n ↦ (h n).1, hm, ?_⟩
  intro i x hx b
  rw [(s i).list_range] at hx
  obtain ⟨j, rfl⟩ := hx
  obtain ⟨n, rfl, rfl, rfl⟩ := decode b i j
  exact ⟨n + 1, (h n).2 ((hm _ _ (row_le n)).1 ((s _).list_mem _))⟩

end Stage

end TopologyByExample.BernsteinGroup
