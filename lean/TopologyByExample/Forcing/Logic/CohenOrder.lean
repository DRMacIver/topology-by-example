/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Conditions

/-!
# Adding a sequence of Cohen reals

A condition is a partial binary table with bounded support
in both directions. One column is one new real. A fresh column
can start with any prescribed finite string. A fresh row can
separate columns or put a set bit on every column of a support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace BinaryCohen

/-- The bounding square witnesses finiteness. It is not part of the data. -/
structure Condition where
  /-- A column and a bit position. -/
  bit : Nat → Nat → Option Bool
  /-- Only a finite square can be occupied. -/
  finite : ∃ b, ∀ i k, b ≤ i ∨ b ≤ k → bit i k = none

/-- The weakest condition. -/
def blank : Condition := ⟨fun _ _ => none, 0, fun _ _ _ => rfl⟩

/-- The extension order on finite binary tables. -/
abbrev order : ForcingOrder where
  Condition := Condition
  nonempty := ⟨blank⟩
  le q p := ∀ i k b, p.bit i k = some b → q.bit i k = some b
  refl _ _ _ _ h := h
  trans h k i j b e := h i j b (k i j b e)

namespace Condition

variable {p q : Condition}

theorem ext (h : ∀ i k, p.bit i k = q.bit i k) : p = q := by
  have he : p.bit = q.bit := funext fun i => funext (h i)
  cases p
  cases q
  cases he
  rfl

theorem blank_le (p : Condition) : order.le p blank := fun _ _ _ h => by cases h

/-- Use q wherever p has no entry. -/
def merge (p q : Condition) : Condition where
  bit i k := (p.bit i k).or (q.bit i k)
  finite := by
    obtain ⟨a, ha⟩ := p.finite
    obtain ⟨b, hb⟩ := q.finite
    refine ⟨max a b, fun i k h => ?_⟩
    rw [ha _ _ (by omega), hb _ _ (by omega)]
    rfl

theorem merge_left (p q : Condition) : order.le (merge p q) p := by
  intro i k b h
  change (p.bit i k).or _ = _
  rw [h]
  rfl

theorem merge_right (h : ∀ i k b, q.bit i k = some b →
    p.bit i k = none ∨ p.bit i k = some b) : order.le (merge p q) q := by
  intro i k b e
  change (p.bit i k).or (q.bit i k) = _
  rcases h i k b e with he | he <;> rw [he, e] <;> rfl

/-- Fill in the first m positions of one fresh row. -/
theorem row (p : Condition) (m : Nat) (f : Nat → Bool) :
    ∃ q, order.le q p ∧ ∃ k, ∀ i < m, q.bit i k = some (f i) := by
  obtain ⟨b, hb⟩ := p.finite
  let r : Condition := {
    bit := fun i k => if i < m ∧ k = b then some (f i) else none
    finite := ⟨max m (b+1), fun _ _ _ => ite_eq_right (by omega)⟩ }
  refine ⟨merge p r, merge_left p r, b, fun i hi => ?_⟩
  change (p.bit i b).or (if _ then _ else _) = _
  rw [hb i b (.inr (Nat.le_refl _)), ite_eq_left ⟨hi, rfl⟩]
  rfl

/-- Install a fresh column with first set bit n. -/
theorem column (p : Condition) (n : Nat) :
    ∃ q, order.le q p ∧ ∃ i, q.bit i n = some true ∧ ∀ k < n, q.bit i k = some false := by
  obtain ⟨b, hb⟩ := p.finite
  let r : Condition := {
    bit := fun i k => if i = b ∧ k ≤ n then some (k == n) else none
    finite := ⟨max b n + 1, fun _ _ _ => ite_eq_right (by omega)⟩ }
  refine ⟨merge p r, merge_left p r, b, ?_, fun k hk => ?_⟩
  · simp [merge, r, hb b n (.inl (Nat.le_refl _))]
  simp [merge, r, hb b k (.inl (Nat.le_refl _)), Nat.le_of_lt hk, Nat.ne_of_lt hk]

theorem distinguish (p : Condition) {i j : Nat} (h : i ≠ j) :
    ∃ q, order.le q p ∧ ∃ k, q.bit i k = some true ∧ q.bit j k = some false := by
  obtain ⟨q, hq, k, he⟩ := p.row (max i j + 1) (fun l => if l = i then true else false)
  exact ⟨q, hq, k, by simpa using he i (by omega),
    by simpa [Ne.symm h] using he j (by omega)⟩

end Condition

end BinaryCohen

end TopologyByExample.Forcing
