/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftIdeals.Shift
public import Mathlib.Order.Filter.Finite
public import Mathlib.Data.Nat.Find
public import Mathlib.Basic.Finite.Prod

/-!
# Distances to separators of an ascending chain

Finite sets exhausting a countable group can be chosen so that each
contains all sums from the preceding set. Count the least level
containing a correction that brings a given point into the separator.
Every fixed translation then changes this distance by a bounded amount,
uniformly in the point and in the separator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.ShiftIdeals

variable {G : Type*} [AddGroup G] {p : ℕ → Free G}

/-- Distances to an expanding sequence of clopen separators. -/
structure Distances (p : ℕ → Free G) where
  /-- At level n, test membership in a set separating pₙ₊₁ from the n-th orbit. -/
  d : ℕ → G → ℕ
  /-- Enlarging separators by finite sets makes the distance eventually vanish. -/
  stop : ∀ t, ∃ m, ∀ n ≥ m, d n t = 0
  /-- Bounded distances are excluded by all earlier ultrafilters. -/
  large : ∀ {j n}, j ≤ n → ∀ k, ∀ᶠ t in (p j).val, k ≤ d n t
  /-- On each shift of the next ultrafilter the distance is bounded. -/
  small : ∀ n z, ∃ k, ∀ᶠ t in (p (n + 1)).val, d n (t + z) ≤ k
  /-- Each fixed translation changes all distances by a uniformly bounded amount. -/
  variation : ∀ z, ∃ k, ∀ n t, d n (t + z) ≤ d n t + k ∧ d n t ≤ d n (t + z) + k

/-- Finite levels with pairwise sums contained in the next level. -/
structure Exhaustion (G : Type*) [AddGroup G] where
  /-- The levels. -/
  K : ℕ → Set G
  /-- Each level is finite. -/
  finite : ∀ n, (K n).Finite
  /-- All levels contain the group identity. -/
  zero : ∀ n, 0 ∈ K n
  /-- The levels exhaust the group. -/
  cover : ∀ t, ∃ n, t ∈ K n
  /-- The levels increase. -/
  mono : Monotone K
  /-- The next level contains all sums of two elements of this level. -/
  add : ∀ {n x y}, x ∈ K n → y ∈ K n → x + y ∈ K (n + 1)

private def exhaust (e : ℕ → G) : ℕ → Set G
  | 0 => {0, e 0}
  | n + 1 =>
    let A := exhaust e n
    insert (e (n + 1)) (A ∪ image2 (· + ·) A A)

theorem exhaustion_exists (G : Type*) [AddGroup G] [Countable G] :
    Nonempty (Exhaustion G) := by
  obtain ⟨e, he⟩ := exists_surjective_nat G
  have hm : Monotone (exhaust e) := by
    apply monotone_nat_of_le_succ
    intro n t ht
    rw [exhaust]
    exact Or.inr (Or.inl ht)
  refine ⟨⟨exhaust e, ?_, fun n ↦ hm n.zero_le (by simp [exhaust]), ?_, hm, ?_⟩⟩
  · intro n
    induction n with
    | zero => simp [exhaust]
    | succ n ih =>
      rw [exhaust]
      exact (ih.union (ih.image2 (· + ·) ih)).insert _
  · intro t
    obtain ⟨i, rfl⟩ := he t
    exact ⟨i, by cases i <;> simp [exhaust]⟩
  · intro n x y hx hy
    rw [exhaust]
    exact Or.inr (Or.inr (mem_image2_of_mem hx hy))

namespace Exhaustion

variable (E : Exhaustion G) {A : Set G} (h : 0 ∈ A) (t : G)

include h in
private theorem correct : ∃ k, ∃ u ∈ E.K k, t + u ∈ A := by
  obtain ⟨k, hk⟩ := E.cover (-t)
  exact ⟨k, -t, hk, by simpa using h⟩

open Classical in
private def distance := Nat.find (E.correct h t)

open Classical in
private theorem spec : ∃ u ∈ E.K (E.distance h t), t + u ∈ A :=
  Nat.find_spec (E.correct h t)

open Classical in
private theorem zero_of_mem (ht : t ∈ A) : E.distance h t = 0 :=
  Nat.eq_zero_of_le_zero (Nat.find_min' (E.correct h t) ⟨0, E.zero 0, by simpa using ht⟩)

open Classical in
private theorem vary {z : G} {k : ℕ} (hz : -z ∈ E.K k) :
    E.distance h (t + z) ≤ E.distance h t + (k + 1) := by
  obtain ⟨u, hu, ht⟩ := E.spec h t
  refine Nat.find_min' (E.correct h _) ⟨-z + u, ?_, by simpa [← add_assoc] using ht⟩
  exact E.add (E.mono (Nat.le_add_left _ _) hz) (E.mono (Nat.le_add_right _ _) hu)

private theorem escapes {q : Free G} (ha : ∀ z, A ∉ (shift q z).val) (k : ℕ) :
    ∀ᶠ t in q.val, k ≤ E.distance h t := by
  have he : ∀ᶠ t in q.val, ∀ z ∈ E.K k, t + z ∉ A :=
    (eventually_all_finite (E.finite k)).mpr fun z _ ↦ Ultrafilter.eventually_not.mpr (ha z)
  filter_upwards [he] with t ht
  by_contra! hl
  obtain ⟨u, hu, htu⟩ := E.spec h t
  exact ht u (E.mono hl.le hu) htu

end Exhaustion

/-- A strict ascending chain in a countable group supplies all the separators at once. -/
theorem distances [Countable G] (hp : ∀ n, orbit (p n) ⊂ orbit (p (n + 1))) :
    Nonempty (Distances p) := by
  obtain ⟨E⟩ := exhaustion_exists G
  choose A ha hb using fun n ↦ separator (hp n)
  let B (n : ℕ) := A n ∪ E.K n
  have h (n : ℕ) : 0 ∈ B n := Or.inr (E.zero n)
  have hm : Monotone (fun n ↦ orbit (p n)) := monotone_nat_of_le_succ fun n ↦ (hp n).1
  refine ⟨⟨fun n ↦ E.distance (h n), ?_, ?_, ?_, ?_⟩⟩
  · intro t
    obtain ⟨m, ht⟩ := E.cover t
    exact ⟨m, fun _ hn ↦ E.zero_of_mem _ _ (Or.inr (E.mono hn ht))⟩
  · intro j n hj
    apply E.escapes
    intro z hz
    have ho : shift (p j) z ∈ orbit (p n) := hm hj (shift_mem _ _)
    have hua : A n ∈ (shift (p j) z).val := by
      have hf := free_cofinite (shift (p j) z) (E.finite n).compl_mem_cofinite
      exact mem_of_superset (inter_mem hz hf) fun _ hx ↦ hx.1.resolve_right hx.2
    obtain ⟨y, hy⟩ := mem_iff.mp ho _ hua
    exact hb n y hy
  · intro n z
    obtain ⟨k, hk⟩ := E.cover (-z)
    refine ⟨k + 1, ?_⟩
    filter_upwards [ha n] with t ht
    simpa [E.zero_of_mem (h n) t (Or.inl ht)] using E.vary (h n) t hk
  · intro z
    obtain ⟨k, hk⟩ := E.cover (-z)
    obtain ⟨l, hl⟩ := E.cover z
    refine ⟨max k l + 1, fun n t ↦ ⟨E.vary _ _ (E.mono (le_max_left _ _) hk), ?_⟩⟩
    simpa using E.vary (h n) (t + z) (z := -z) (k := max k l)
      (by simpa using E.mono (le_max_right k l) hl)

end TopologyByExample.ShiftIdeals
