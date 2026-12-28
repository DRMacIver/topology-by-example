/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceWords

/-!
# The first matching entry

In the list presentation of A. Dow's *Compact C-closed spaces need not be sequential*,
the bounded formula for disagreement at a split is equivalent to reading a
deciding prefix of the decoded list.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Vote

open TopologyByExample.Forcing MeasuredQSet Split

open Classical in
/-- The characteristic bit on the indicated branch. -/
def bit (r j : ZFSet.{u}) : Bool := decide (j ∈ r)

/-- The test for either input kind with mismatch set Y. -/
def matchesAt (O i Y : ZFSet.{u}) : ℕ ⊕ ZFSet.{u} → Prop
  | .inl k => i = ZFSet.pair O (zfNat k)
  | .inr l => i = l ∨ Active i l ∧ l ∈ Y

variable {O A j s i Y r : ZFSet.{u}}

/-- Characteristic bits encode membership. -/
theorem bit_true : bit r j = true ↔ j ∈ r := by simp [bit]

/-- On ordinal inputs the match is the exit rule. -/
theorem matches_exit (hi : ZFSet.IsOrdinal i) :
    matchesAt O i Y = exit (· ∈ ·) i (· ∈ Y) := by
  funext x
  apply propext
  cases x with
  | inl k =>
    exact iff_of_false (fun he ↦ not_ord_pair O (zfNat k) (he ▸ hi)) id
  | inr l => simp only [matchesAt, exit, Active, hi, not_true_eq_false, or_false]

/-- On tagged inputs the match is the singleton and level rule for rows. -/
theorem matches_row (ho : ZFSet.IsOrdinal O) (hj : j ∈ O) (k : ℕ) {x : ℕ ⊕ ZFSet.{u}}
    (h : Legal j x) :
    matchesAt O (ZFSet.pair O (zfNat k)) Y x ↔ natural k (· ∈ Y) x := by
  cases x with
  | inl m =>
    simp only [matchesAt, natural, ZFSet.pair_inj, zfNat_injective.eq_iff, true_and, eq_comm]
  | inr l =>
    have hn : ZFSet.pair O (zfNat k) ≠ l := fun he ↦
      not_ord_pair _ _ (he.symm ▸ (ho.mem hj).mem h)
    simp [matchesAt, natural, Active, not_ord_pair, hn]

private theorem fires_iff (ho : ZFSet.IsOrdinal O) (hd : Decoder O A) (hj : j ∈ O)
    (n : ℕ) (Q : ZFSet.{u} → Prop) :
    Fires A i j Y (zfNat n) Q ↔
      matchesAt O i Y (symbol O A j n).1 ∧ Q (digit (symbol O A j n).2) := by
  have hs := encodes hd hj n
  have hm : (i = tag O (symbol O A j n).1 ∨ tag O (symbol O A j n).1 ∈ j ∧
      Active i (tag O (symbol O A j n).1) ∧ tag O (symbol O A j n).1 ∈ Y) ↔
      matchesAt O i Y (symbol O A j n).1 := by
    have hl := hs.1
    cases he : (symbol O A j n).1 with
    | inl k => simp [tag, matchesAt, single_not_level ho hj]
    | inr l =>
      rw [he] at hl
      simp [tag, matchesAt, show l ∈ j from hl]
  constructor
  · rintro ⟨_, _, h, rfl, l, u, rfl, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hs.unique hd hj h)
    exact ⟨hm.mp h1, h2⟩
  · exact fun h ↦ ⟨_, _, hs.2, rfl, _, _, rfl, hm.mpr h.1, h.2⟩

private theorem first (f : ℕ → Symbol.{u}) (m : ℕ ⊕ ZFSet.{u} → Prop)
    (b : Bool) (w : List ℕ) :
    read m (w.map f) = some b ↔
      ∃ k n : ℕ, w[k]? = some n ∧ (m (f n).1 ∧ (f n).2 = b) ∧
        ∀ l a : ℕ, w[l]? = some a → l < k → ¬m (f a).1 := by
  classical
  induction w with
  | nil => simp [Split.read]
  | cons n w ih =>
    rw [List.map_cons, show f n :: w.map f = ((f n).1, (f n).2) :: w.map f from rfl, Split.read]
    constructor
    · intro h
      split at h
      · exact ⟨0, n, rfl, ⟨by assumption, Option.some.inj h⟩,
          fun _ _ _ hl ↦ (Nat.not_lt_zero _ hl).elim⟩
      · obtain ⟨k, a, ha, hb, hc⟩ := ih.mp h
        refine ⟨k+1, a, ha, hb, ?_⟩
        rintro (_ | l) x hx hl
        · obtain rfl := Option.some.inj (show some n = some x from hx)
          assumption
        · exact hc _ _ hx (Nat.lt_of_succ_lt_succ hl)
    · rintro ⟨_ | k, a, ha, hb, hc⟩
      · obtain rfl := Option.some.inj (show some n = some a from ha)
        rw [ite_eq_left hb.1, hb.2]
      · rw [ite_eq_right (hc 0 n rfl (Nat.zero_lt_succ _))]
        exact ih.mpr ⟨k, a, ha, hb, fun l x hx hl ↦ hc (l+1) x hx (Nat.succ_lt_succ hl)⟩

private theorem pair_node {w : List ℕ} {k n : ZFSet.{u}} (h : ZFSet.pair k n ∈ node w) :
    ∃ x y : ℕ, k = zfNat x ∧ n = zfNat y ∧ w[x]? = some y := by
  obtain ⟨d, hd, hf⟩ := mem_finSeqs.mp (node_mem w)
  obtain ⟨hk, hn⟩ := ZFSet.pair_mem_prod.mp (hf.1 h)
  obtain ⟨x, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hd hk)
  obtain ⟨y, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨_, _, rfl, rfl, pair_mem_node.mp h⟩

private theorem opposite_digit (b : Bool) : (digit.{u} b = ∅ ↔ j ∈ r) ↔ b = !(bit r j) := by
  rw [digit_empty, ← bit_true]
  cases b <;> cases bit r j <;> decide

/-- The bounded formula says exactly that the first hit gives the opposite bit. -/
theorem opposite_iff (ho : ZFSet.IsOrdinal O) (hd : Decoder O A) (hj : j ∈ O)
    (hs : s ∈ finSeqs ZFSet.omega) :
    Opposite A i j Y r s ↔
      read (matchesAt O i Y) (stem O A j s) = some (!(bit r j)) := by
  obtain ⟨w, rfl⟩ := exists_node hs
  rw [stem, raw_node, first]
  constructor
  · rintro ⟨k, n, h, h1, h2⟩
    obtain ⟨x, y, rfl, rfl, hx⟩ := pair_node h
    obtain ⟨hm, hb⟩ := (fires_iff ho hd hj _ _).mp h1
    refine ⟨_, _, hx, ⟨hm, (opposite_digit _).mp hb⟩, fun l a hl ha hma ↦ ?_⟩
    exact h2 _ _ (pair_mem_node.mpr hl) (zfNat_mem_iff.mpr ha)
      ((fires_iff ho hd hj _ _).mpr ⟨hma, trivial⟩)
  · rintro ⟨k, n, h, ⟨hm, hb⟩, hc⟩
    refine ⟨_, _, pair_mem_node.mpr h, (fires_iff ho hd hj _ _).mpr
      ⟨hm, (opposite_digit _).mpr hb⟩, fun l a hl ha hx ↦ ?_⟩
    obtain ⟨x, y, rfl, rfl, he⟩ := pair_node hl
    exact hc x y he (zfNat_mem_iff.mp ha) ((fires_iff ho hd hj _ _).mp hx).1

end TopologyByExample.OpenProblems.Resolved.Dow.Vote
