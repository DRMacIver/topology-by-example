/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OdExpansion.Turns

/-!
# Reading one bit from a wrapping walk

On each ray count marked vertices strictly closer to the hub. The parity
changes across the outward edge of a marked vertex. If only one colour
can carry a mark and that colour is crossed straight, the two endpoints
of the walk therefore recover its bit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

variable {n : ℕ} {lab : Vertex n → Option ℕ} {q : ℕ}

/-- Count bits before index j on a fixed ray, modulo two. -/
def prefixParity (tag : Vertex n → Bool) (i : Fin n) : ℕ → Bool
  | 0 => false
  | j + 1 => prefixParity tag i j ^^ tag (some (i, j))

/-- Parity measured along the unique path from the hub, excluding both endpoints. -/
def parity (tag : Vertex n → Bool) : Vertex n → Bool
  | none => false
  | some (i, j) => prefixParity tag i j

variable {tag : Vertex n → Bool} {a b v : Vertex n}

private theorem parity_const (ha : tag a = false) (hb : tag b = false) (h : Adj a b) :
    parity tag a = parity tag b := by
  obtain _ | ⟨i, k⟩ := a <;> obtain _ | ⟨j, l⟩ := b
  · exact h.elim
  · change l = 0 at h
    subst l
    rfl
  · change k = 0 at h
    subst k
    rfl
  obtain ⟨rfl, rfl | rfl⟩ := h <;> simp [parity, prefixParity, ha, hb]

private theorem parity_pass (hv : v ≠ none) (ha : tag a = false) (hb : tag b = false)
    (he : Adj v a) (hf : Adj v b) (hne : a ≠ b) :
    parity tag b = (parity tag a ^^ tag v) := by
  obtain _ | ⟨i, k⟩ := v
  · exact (hv rfl).elim
  have either {x} (hx : Adj (some (i, k)) x) (ht : tag x = false) :
      (x = ray i k ∧ parity tag x = prefixParity tag i k) ∨
      (x = some (i, k + 1) ∧
        parity tag x = (prefixParity tag i k ^^ tag (some (i, k)))) := by
    obtain _ | ⟨j, l⟩ := x
    · change k = 0 at hx
      subst k
      exact Or.inl ⟨rfl, rfl⟩
    obtain ⟨rfl, rfl | rfl⟩ := hx
    · exact Or.inr ⟨rfl, rfl⟩
    · exact Or.inl ⟨rfl, by simp [parity, prefixParity, ht]⟩
  rcases either he ha with ⟨hx, hx'⟩ | ⟨hx, hx'⟩ <;>
    rcases either hf hb with ⟨hy, hy'⟩ | ⟨hy, hy'⟩
  · exact (hne (hx.trans hy.symm)).elim
  · rw [hx', hy']
  · rw [hx', hy']
    cases prefixParity tag i k <;> cases tag (some (i, k)) <;> rfl
  exact (hne (hx.trans hy.symm)).elim

variable {f : ℕ → Vertex n}

private theorem Wrapping.unique (w : Wrapping lab f) (hq : 0 < q)
    {k : ℕ} (hk : k ≤ 2 * n + 2) (he : lab (f k) = some q) : k = 2 * q := by
  rcases hk.eq_or_lt with rfl | hk
  · rw [w.last] at he
    have := Option.some.inj he
    omega
  let j := k / 2
  have hj : j ≤ n := by omega
  rcases show k = 2 * j ∨ k = 2 * j + 1 by omega with h | h
  · rw [h, w.even j hj] at he
    exact h.trans (congrArg (2 * ·) (Option.some.inj he))
  rw [h, w.odd j hj] at he
  contradiction

/-- Parity along a complete word changes by the bit at the safe colour. -/
theorem Safe.read (h : Safe lab q) (hn : 2 ≤ n)
    (w : Wrapping lab f) (ht : ∀ v, tag v = true → lab v = some q) :
    parity tag (f (2 * n + 2)) = (parity tag (f 0) ^^ tag (f (2 * q))) := by
  have hp := h.pos
  have hb := h.bound
  have ht' (k : ℕ) (hk : k ≤ 2 * n + 2) (hne : k ≠ 2 * q) : tag (f k) = false :=
    Bool.eq_false_iff.mpr fun he ↦ hne (w.unique hp hk (ht _ he))
  have eq (j k : ℕ) (hjk : j ≤ k) (hk : k ≤ 2 * n + 2) (hs : k < 2 * q ∨ 2 * q < j) :
      parity tag (f j) = parity tag (f k) := by
    induction k, hjk using Nat.le_induction with
    | base => rfl
    | succ k _ ih =>
      exact (ih (by omega) (by omega)).trans
        (parity_const (ht' k (by omega) (by omega)) (ht' (k + 1) hk (by omega))
          (w.step k (by omega)))
  rw [← eq (2 * q + 1) (2 * n + 2) (by omega) le_rfl (by omega),
    eq 0 (2 * q - 1) (by omega) (by omega) (by omega)]
  obtain ⟨hv, he⟩ := h.passage w hn
  apply parity_pass hv (ht' _ (by omega) (by omega)) (ht' _ (by omega) (by omega)) _
    (w.step _ (by omega)) he
  have := adj_symm (w.step (2 * q - 1) (by omega))
  rwa [show 2 * q - 1 + 1 = 2 * q by omega] at this

end TopologyByExample.OdExpansion
