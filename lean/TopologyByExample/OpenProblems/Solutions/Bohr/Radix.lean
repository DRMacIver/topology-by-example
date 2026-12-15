/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.ZMod.Basic
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Combining finite colourings without carries

This adapts the proof of Theorem 1 from Proposition 3 in Section 2 of
*A Bohr recurrent set of integers with a finitely colorable distance graph*,
Hexagon 2612.01885v1 (Ryan Alweiss, submitting contributor).

Start with period two. Use two charts offset by half the period, which
stay compatible when the period is multiplied by an odd number. For
each forbidden shift at least one chart separates the two integers
without crossing a period boundary. Appending a new digit preserves
this invariant because that digit depends only on the period quotient.
An ultrafilter limit gives the colouring on all levels simultaneously.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

open Filter

private theorem same_block {m x s r t : ℤ} (hm : 0 < m) (he : x = r + m * t)
    (hr : 0 ≤ r) (hr' : r < m) (hs : 0 ≤ r + s) (hs' : r + s < m) :
    (x + s) / m = x / m := by
  rw [he, add_right_comm, Int.add_mul_ediv_left _ _ hm.ne',
    Int.add_mul_ediv_left _ _ hm.ne', Int.ediv_eq_zero_of_lt hr hr',
    Int.ediv_eq_zero_of_lt hs hs']

private theorem two_charts {p s : ℤ} (hp : 0 < p) (hs : |s| ≤ p) (x : ℤ) :
    (x + s) / (2 * p) = x / (2 * p) ∨
    (x + p + s) / (2 * p) = (x + p) / (2 * p) := by
  let r := x % (2 * p)
  let t := x / (2 * p)
  have hm : 0 < 2 * p := by omega
  have hr : 0 ≤ r := Int.emod_nonneg x hm.ne'
  have hr' : r < 2 * p := Int.emod_lt_of_pos x hm
  have he : x = r + 2 * p * t := by rw [mul_comm (2 * p) t]; exact (Int.emod_add_ediv_mul _ _).symm
  rw [abs_le] at hs
  by_cases h : r + s < 0
  · right
    exact same_block (r := r + p) (t := t) hm (by omega) (by omega)
      (by omega) (by omega) (by omega)
  by_cases h' : r + s < 2 * p
  · exact Or.inl (same_block hm he hr hr' (by omega) h')
  right
  exact same_block (r := r - p) (t := t + 1) hm (by rw [he]; ring)
    (by omega) (by omega) (by omega) (by omega)

private structure Stage (k : ℕ) where
  p : ℤ
  pos : 0 < p
  left : ℤ → ZMod k
  right : ℤ → ZMod k

namespace Stage

variable {k : ℕ}

private def separates (u : Stage k) (s : ℤ) : Prop :=
  ∀ x, ((x + s) / (2 * u.p) = x / (2 * u.p) ∧ u.left (x + s) ≠ u.left x) ∨
    ((x + u.p + s) / (2 * u.p) = (x + u.p) / (2 * u.p) ∧ u.right (x + s) ≠ u.right x)

private def extend (u : Stage k) (q : ℤ) (hq : 0 < q) (c : ℤ → ZMod k) : Stage k where
  p := u.p * q
  pos := mul_pos u.pos hq
  left x := u.left x + c (x / (2 * u.p))
  right x := u.right x + c ((x + u.p) / (2 * u.p))

private theorem larger {p x y q : ℤ} (hp : 0 < p) (h : x / (2 * p) = y / (2 * p)) :
    x / (2 * (p * q)) = y / (2 * (p * q)) := by
  rw [← mul_assoc, ← Int.ediv_ediv_of_nonneg (by omega : 0 ≤ 2 * p),
    ← Int.ediv_ediv_of_nonneg (by omega : 0 ≤ 2 * p), h]

private theorem preserve (u : Stage k) {q : ℤ} (hq : 0 < q) (ho : Odd q)
    (c : ℤ → ZMod k) {s : ℤ} (hs : u.separates s) :
    (u.extend q hq c).separates s := by
  intro x
  rcases hs x with ⟨h,e⟩ | ⟨h,e⟩
  · exact Or.inl ⟨larger u.pos h, by simpa [extend,h] using e⟩
  right
  refine ⟨larger u.pos ?_, ?_⟩
  · obtain ⟨t,ht⟩ := ho
    have h1 : u.p * q = u.p + 2 * u.p * t := by rw [ht]; ring
    have hp : 2 * u.p ≠ 0 := (mul_pos (by decide) u.pos).ne'
    change (x + u.p * q + s) / (2 * u.p) = (x + u.p * q) / (2 * u.p)
    rw [h1, ← add_assoc, add_right_comm, Int.add_mul_ediv_left _ _ hp,
      Int.add_mul_ediv_left _ _ hp, h]
  · simpa [extend, add_right_comm x s u.p, h] using e

private def periodic (u : Stage k) : Prop :=
  ∀ x t, u.left (x + 2 * u.p * t) = u.left x ∧ u.right (x + 2 * u.p * t) = u.right x

private theorem periodic_extend (u : Stage k) (hu : u.periodic) {q : ℤ}
    (hq : 0 < q) (c : ℤ → ZMod k) (hc : ∀ x t, c (x + q * t) = c x) :
    (u.extend q hq c).periodic := by
  intro x t
  have hp : 2 * u.p ≠ 0 := (mul_pos (by decide) u.pos).ne'
  have he : 2 * (u.p * q) * t = 2 * u.p * (q * t) := by ring
  obtain ⟨hl,hr⟩ := hu x (q * t)
  simp only [extend, he, hl, hr, add_right_comm x (2 * u.p * (q * t)) u.p,
    Int.add_mul_ediv_left _ _ hp, hc, and_self]

private theorem new_shift (u : Stage k) (hu : u.periodic) {q : ℤ} (hq : 0 < q)
    (c : ℤ → ZMod k) {a : ℤ} (ha : 2 * |a| ≤ q) (hc : ∀ x, c (x + a) ≠ c x) :
    (u.extend q hq c).separates (2 * u.p * a) := by
  have hp : 2 * u.p ≠ 0 := (mul_pos (by decide) u.pos).ne'
  have hs : |2 * u.p * a| ≤ u.p * q := by
    rw [abs_mul, abs_of_pos (mul_pos (by decide) u.pos), mul_comm 2, mul_assoc]
    exact mul_le_mul_of_nonneg_left ha u.pos.le
  intro x
  obtain ⟨hl, hr⟩ := hu x a
  rcases two_charts (mul_pos u.pos hq) hs x with h | h
  · left
    refine ⟨h, ?_⟩
    simpa [extend, hl, Int.add_mul_ediv_left _ _ hp] using hc (x / (2 * u.p))
  · right
    refine ⟨h, ?_⟩
    simpa [extend, hr, add_right_comm x (2 * u.p * a) u.p, Int.add_mul_ediv_left _ _ hp]
      using hc ((x + u.p) / (2 * u.p))

end Stage

/-- At level n, require a set of shifts satisfying R n. The hypothesis gives a new
digit for any previous period m. The number of colours k is fixed throughout. -/
public theorem assemble {k : ℕ} [NeZero k] (R : ℕ → Set ℤ → Prop)
    (h : ∀ n (m : ℤ), 0 < m → ∃ q : ℤ, 0 < q ∧ Odd q ∧
      ∃ (c : ℤ → ZMod k) (D : Set ℤ), R n D ∧ (∀ x t, c (x + q * t) = c x) ∧
        ∀ s ∈ D, ∃ a, s = m * a ∧ 2 * |a| ≤ q ∧ ∀ x, c (x + a) ≠ c x) :
    ∃ f : ℤ → ZMod k × ZMod k, ∀ n, ∃ D, R n D ∧ ∀ s ∈ D, ∀ x, f (x + s) ≠ f x := by
  let S := {u : Stage k // u.periodic}
  have step (n : ℕ) (u : S) :
      ∃ v : S, (∀ s, u.val.separates s → v.val.separates s) ∧
        ∃ D, R n D ∧ ∀ s ∈ D, v.val.separates s := by
    obtain ⟨q,hq,ho,c,D,hd,hc,hs⟩ := h n (2 * u.val.p) (mul_pos (by decide) u.val.pos)
    refine ⟨⟨_, u.val.periodic_extend u.property hq c hc⟩,
      fun _ ↦ u.val.preserve hq ho c, D, hd, ?_⟩
    intro s hsd
    obtain ⟨a,rfl,ha,he⟩ := hs s hsd
    exact u.val.new_shift u.property hq c ha he
  choose next hnext using step
  let start : S := ⟨⟨1, by decide, fun _ ↦ 0, fun _ ↦ 0⟩, fun _ _ ↦ ⟨rfl,rfl⟩⟩
  let u : ℕ → S := Nat.rec start next
  let b (x : ℤ) (n : ℕ) := ((u n).val.left x, (u n).val.right x)
  let p : Ultrafilter ℕ := Ultrafilter.of atTop
  have hex (x : ℤ) : ∃ v, ∀ᶠ n in p, b x n = v :=
    Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_, rfl⟩)
  choose f hf using hex
  refine ⟨f, fun n ↦ ?_⟩
  obtain ⟨D,hd,hs⟩ := (hnext n (u n)).2
  refine ⟨D, hd, fun s hsd x hx ↦ ?_⟩
  have he (j : ℕ) (hj : n + 1 ≤ j) : (u j).val.separates s := by
    induction j, hj using Nat.le_induction with
    | base => exact hs s hsd
    | succ j _ ih => exact (hnext j (u j)).1 s ih
  have hn : ∀ᶠ j in p, n + 1 ≤ j :=
    (eventually_ge_atTop _).filter_mono (Ultrafilter.of_le atTop)
  obtain ⟨j,hj,h₁,h₂⟩ := (hn.and ((hf (x + s)).and (hf x))).exists
  have eq : b (x + s) j = b x j := h₁.trans (hx.trans h₂.symm)
  rcases he j hj x with ⟨_, hne⟩ | ⟨_, hne⟩
  · exact hne (congrArg Prod.fst eq)
  · exact hne (congrArg Prod.snd eq)

end TopologyByExample.OpenProblems.Solutions.Bohr
