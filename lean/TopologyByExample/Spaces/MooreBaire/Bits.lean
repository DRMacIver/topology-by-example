/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Nat.Find
public import Mathlib.Data.Set.Basic

/-!
# Splittings at missing binary sequences

Each node of a tree carries a copy of the eventually zero binary sequences.
At any missing sequence, the parity of the first disagreement cuts such
a copy into clopen pieces which meet every cylinder at that sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MooreBaire

/-- Binary sequences. -/
abbrev Bits := ℕ → Bool

/-- The eventually zero sequences making up each countable copy. -/
def Q := {x : Bits // ∃ n, ∀ i ≥ n, x i = false}

/-- The missing sequences with arbitrarily late ones. -/
def R := {r : Bits // ∀ n, ∃ i ≥ n, r i = true}

instance : Inhabited Q := ⟨⟨fun _ ↦ false, 0, fun _ _ ↦ rfl⟩⟩

instance : Inhabited R := ⟨⟨fun _ ↦ true, fun n ↦ ⟨n, le_rfl, rfl⟩⟩⟩

/-- Agreement on the first n bits. -/
def Same (n : ℕ) (x y : Bits) := ∀ i < n, x i = y i

variable {n m : ℕ} {x y z : Bits}

theorem Same.refl (n) (x) : Same n x x := fun _ _ ↦ rfl

theorem Same.symm (h : Same n x y) : Same n y x := fun _ hi ↦ (h _ hi).symm

theorem Same.trans (h : Same n x y) (h' : Same n y z) : Same n x z :=
  fun _ hi ↦ (h _ hi).trans (h' _ hi)

theorem Same.shorten (h : Same n x y) (hm : m ≤ n) : Same m x y :=
  fun _ hi ↦ h _ (hi.trans_le hm)

theorem exists_extend (x : Bits) (n : ℕ) (v : Bool) :
    ∃ q : Q, Same n x q.val ∧ q.val n = v := by
  let y (i : ℕ) := if i < n then x i else if i = n then v else false
  have hy : ∀ i ≥ n + 1, y i = false := by
    intro i hi
    have h : n < i := hi
    simp only [y, not_lt.mpr h.le, h.ne', ite_false]
  exact ⟨⟨y, n + 1, hy⟩, fun i hi ↦ (ite_eq_left hi).symm, by simp [y]⟩

/-- Clopen halves of a copy, divided by the parity of the first difference. -/
def W (r : R) : Set Q :=
  {q | ∃ n, n % 2 = 0 ∧ Same n r.val q.val ∧ r.val n ≠ q.val n}

private theorem first (r : R) (q : Q) :
    ∃ n, Same n r.val q.val ∧ r.val n ≠ q.val n := by
  obtain ⟨k, hk⟩ := q.property
  obtain ⟨j, hj, he⟩ := r.property k
  have h : ∃ i, r.val i ≠ q.val i := ⟨j, by rw [he, hk j hj]; decide⟩
  exact ⟨Nat.find h, fun _ hi ↦ not_not.mp (Nat.find_min h hi), Nat.find_spec h⟩

private theorem mem_iff {r : R} {q : Q} (h : Same n r.val q.val) (hne : r.val n ≠ q.val n) :
    q ∈ W r ↔ n % 2 = 0 := by
  refine ⟨?_, fun he ↦ ⟨n, he, h, hne⟩⟩
  rintro ⟨m, he, hm, hm'⟩
  rcases lt_trichotomy m n with hlt | rfl | hgt
  · exact (hm' (h _ hlt)).elim
  · exact he
  exact (hne (hm _ hgt)).elim

theorem determined (r : R) (q : Q) :
    ∃ k, ∀ p : Q, Same k q.val p.val → (p ∈ W r ↔ q ∈ W r) := by
  obtain ⟨n, hn, hne⟩ := first r q
  refine ⟨n + 1, fun p hp ↦ ?_⟩
  rw [mem_iff hn hne]
  exact mem_iff (hn.trans (hp.shorten (Nat.le_succ _))) (by
    rw [← hp _ (Nat.lt_succ_self _)]
    exact hne)

theorem split_cylinder (r : R) (n : ℕ) :
    (∃ q ∈ W r, Same n r.val q.val) ∧ (∃ q ∉ W r, Same n r.val q.val) := by
  have aux (k : ℕ) (hk : n ≤ k) : ∃ q : Q, Same n r.val q.val ∧
      (q ∈ W r ↔ k % 2 = 0) := by
    obtain ⟨q, h, he⟩ := exists_extend r.val k (!(r.val k))
    exact ⟨q, h.shorten hk, mem_iff h (by rw [he]; cases r.val k <;> decide)⟩
  obtain ⟨q, hq, hq'⟩ := aux (2 * n) (by omega)
  obtain ⟨p, hp, hp'⟩ := aux (2 * n + 1) (by omega)
  exact ⟨⟨q, hq'.mpr (by omega), hq⟩, p, fun h ↦ by have := hp'.mp h; omega, hp⟩


/-- A branch of the tree of labels. -/
abbrev Branch := ℕ → R

/-- A copy index. The coordinates at or beyond its depth are padding. -/
abbrev Node := ℕ × Branch

/-- The node of a branch at a fixed depth. -/
def stem (f : Branch) (n : ℕ) : Node := (n, fun i ↦ if i < n then f i else default)

theorem eventually_ne {f g : Branch} (hne : f ≠ g) :
    ∃ N, ∀ n ≥ N, stem f n ≠ stem g n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine ⟨i + 1, fun n hn he ↦ hi ?_⟩
  simpa only [stem, ite_eq_left (show i < n from hn)] using
    congrArg (fun t : Node ↦ t.2 i) he

theorem exists_branch (pick : Node → R) : ∃ f : Branch, ∀ n, f n = pick (stem f n) := by
  let step (n : ℕ) (prev : ∀ i, i < n → R) :=
    pick (n, fun i ↦ if h : i < n then prev i h else default)
  let f : Branch := fun n ↦ Nat.strongRecOn n step
  refine ⟨f, fun n ↦ ?_⟩
  rw [show f n = step n (fun i _ ↦ f i) from Nat.strongRecOn_eq step n]
  simp only [step, stem, dite_eq_ite]

end TopologyByExample.MooreBaire
