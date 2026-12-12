/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0375.WeakP

/-!
# The levels of Kunen's inverse system

The level sets are `K 0 = ℕ` and `K (n + 1) = K n × Set (K n)`, so `|K (n + 1)| = 2^|K n|`
(the cardinals `ℶ_n`). The bonding maps are the first projections. On `K 0` we take any free
ultrafilter, and `p (n + 1)` is a pair-good ultrafilter on `K (n + 1)` projecting onto `p n`.
Kunen instead takes good ultrafilters on the cardinals `ℶ_n` and finds onto maps between them
carrying one to the next; projecting from a product avoids that step.

We also build, for every point `a` of a level `K N`, a thread `(t m)_m` with `t N = a` and
`(t (m + 1)).1 = t m`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- The level sets: `K 0 = ℕ` and `K (n + 1) = K n × Set (K n)`. -/
abbrev K : ℕ → Type
  | 0 => ℕ
  | n + 1 => Pt (K n)

/-- Every level is infinite. -/
instance instInfiniteK : ∀ n, Infinite (K n)
  | 0 => (inferInstance : Infinite ℕ)
  | n + 1 => by
    have := instInfiniteK n
    exact (inferInstance : Infinite (Pt (K n)))

/-- The chosen ultrafilters: a free ultrafilter on `ℕ`, then pair-good extensions. -/
def p : ∀ n, Ultrafilter (K n)
  | 0 => Ultrafilter.of (cofinite : Filter ℕ)
  | n + 1 => goodExt (p n)

theorem p_succ (n : ℕ) : p (n + 1) = goodExt (p n) := rfl

/-- The bonding maps carry each chosen ultrafilter to the previous one. -/
theorem map_fst_p (n : ℕ) : (p (n + 1)).map (Prod.fst : K (n + 1) → K n) = p n :=
  goodExt_map_fst (p n)

/-- No chosen ultrafilter is principal. -/
theorem p_ne_pure : ∀ (n : ℕ) (a : K n), p n ≠ pure a
  | 0, a, h => by
    have h1 : ({a}ᶜ : Set ℕ) ∈ p 0 := Ultrafilter.of_le _ (by simp)
    rw [h] at h1
    exact h1 rfl
  | n + 1, a, h => by
    apply p_ne_pure n a.1
    rw [← map_fst_p n, h, Ultrafilter.map_pure]

theorem card_K_succ (n : ℕ) : #(K (n + 1)) = #(Set (K n)) := card_pt (K n)

theorem card_K_lt_succ (n : ℕ) : #(K n) < #(K (n + 1)) := by
  rw [card_K_succ, mk_set]; exact cantor _

theorem card_K_mono {m n : ℕ} (h : m ≤ n) : #(K m) ≤ #(K n) := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans (card_K_lt_succ _).le

/-- Every chosen ultrafilter above level `0` is pair-good for index types of at most its size. -/
theorem p_pairGood (n : ℕ) (ι : Type) (hι : #ι ≤ #(K (n + 1))) : PairGood (p (n + 1)) ι := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hι
  exact (goodExt_pairGood (p n)).of_injective e e.injective

/-- A set of fewer than `|K (n + 1)|` ultrafilters other than `p (n + 1)` is avoided by a member
of `p (n + 1)`. -/
theorem p_avoid (n : ℕ) (S : Set (Ultrafilter (K (n + 1)))) (hpS : p (n + 1) ∉ S)
    (hS : #S < #(K (n + 1))) : ∃ A ∈ p (n + 1), ∀ u ∈ S, A ∉ u :=
  exists_avoid (p_pairGood n) S hpS hS

/-! ### Threads through a point -/

/-- The projection from a higher level to a lower one. -/
def down {m N : ℕ} (h : m ≤ N) : K N → K m :=
  Nat.leRecOn (motive := fun k ↦ K k → K m) h (fun f x ↦ f x.1) id

/-- The section from a lower level to a higher one, padding with empty sets. -/
def up {N m : ℕ} (h : N ≤ m) (x : K N) : K m :=
  Nat.leRecOn (motive := K) h (fun y ↦ ((y, ∅) : Pt _)) x

theorem down_self {m : ℕ} (x : K m) : down (le_refl m) x = x := by
  simp [down, Nat.leRecOn_self]

theorem down_succ {m N : ℕ} (h : m ≤ N) (x : K (N + 1)) :
    down (h.trans (Nat.le_succ N)) x = down h x.1 := by
  simp only [down]
  rw [Nat.leRecOn_succ h]

theorem down_fst {m N : ℕ} (h : m + 1 ≤ N) (x : K N) :
    (down h x).1 = down (Nat.le_of_succ_le h) x := by
  induction N, h using Nat.le_induction with
  | base => rw [down_self]; exact ((down_succ (le_refl m) x).trans (down_self _)).symm
  | succ N hN ih =>
    rw [down_succ hN, ih, ← down_succ]

theorem up_self {m : ℕ} (x : K m) : up (le_refl m) x = x := by
  simp [up, Nat.leRecOn_self]

theorem up_succ {N m : ℕ} (h : N ≤ m) (x : K N) :
    up (h.trans (Nat.le_succ m)) x = ((up h x, ∅) : Pt (K m)) := by
  simp only [up]
  rw [Nat.leRecOn_succ h]

/-- The thread through a point `a` of level `N`. -/
def thread {N : ℕ} (a : K N) (m : ℕ) : K m :=
  if h : m ≤ N then down h a else up (le_of_not_ge h) a

theorem thread_self {N : ℕ} (a : K N) : thread a N = a := by
  simp [thread, down_self]

theorem thread_fst {N : ℕ} (a : K N) (m : ℕ) : (thread a (m + 1)).1 = thread a m := by
  by_cases h1 : m + 1 ≤ N
  · simp only [thread, dite_eq_left h1, dite_eq_left (Nat.le_of_succ_le h1)]
    exact down_fst h1 a
  · have h2 : N ≤ m := Nat.le_of_lt_succ (lt_of_not_ge h1)
    simp only [thread, dite_eq_right h1]
    rcases lt_or_eq_of_le h2 with h3 | rfl
    · simp only [dite_eq_right (not_le.mpr h3)]
      rw [up_succ h2]
    · simp only [dite_eq_left (le_refl N), down_self]
      rw [up_succ (le_refl N), up_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp0375
