/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Computability.Primrec.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Order.Filter.AtTopBot.Tendsto
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Alphabets and widths

Let `e₀(n) = n` and `e_{r+1}(n) = 2 ^ e_r(n)`. We fix the sequence `m₀ = 16`,
`m_{j+1} = e_{j+3}(m_j)`. The alphabets of the construction have at most `e_r(m_j)` letters at the
place `j`, for a fixed `r`. The widths of the lists are the roots `⌊m_j ^ (1 / a)⌋`. All finite
products of earlier alphabets, and their powers with exponent `j`, are eventually below every width.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.EightModels

open Filter

/-- The iterated exponential function with base two. -/
def tower : ℕ → ℕ → ℕ
  | 0, n => n
  | r + 1, n => 2 ^ tower r n

/-- The numbers which measure the size of the alphabets. -/
def mark : ℕ → ℕ
  | 0 => 16
  | j + 1 => tower (j + 3) (mark j)

/-- The greatest number whose power with exponent `a` is at most `m_j`. -/
def width (a j : ℕ) : ℕ := Nat.findGreatest (fun x ↦ x ^ a ≤ mark j) (mark j)

/-- The alphabets have at most `e_r(m_j)` letters, for some `r`. -/
def Small (H : ℕ → ℕ) : Prop := ∃ r, ∀ j, H j ≤ tower r (mark j)

/-! ### Iterated exponentials -/

theorem le_tower (r n : ℕ) : n ≤ tower r n := by
  induction r with
  | zero => exact le_rfl
  | succ r ih => exact ih.trans Nat.lt_two_pow_self.le

theorem tower_mono_right (r : ℕ) : Monotone (tower r) := by
  induction r with
  | zero => exact fun _ _ h ↦ h
  | succ r ih => exact fun _ _ h ↦ Nat.pow_le_pow_right two_pos (ih h)

theorem tower_mono_left (n : ℕ) : Monotone fun r ↦ tower r n :=
  monotone_nat_of_le_succ fun _ ↦ Nat.lt_two_pow_self.le

theorem tower_tower (r s n : ℕ) : tower r (tower s n) = tower (r + s) n := by
  induction r with
  | zero => rw [Nat.zero_add]; rfl
  | succ r ih =>
    rw [Nat.succ_add]
    exact congrArg (2 ^ ·) ih

private theorem sq_le_two_pow {n : ℕ} (h : 4 ≤ n) : n * n ≤ 2 ^ n := by
  induction n, h using Nat.le_induction with
  | base => decide
  | succ n hn ih => rw [pow_succ]; nlinarith

/-- A power whose exponent is at most the argument costs two exponentials. -/
theorem tower_pow_le {r n k : ℕ} (hn : 4 ≤ n) (hk : k ≤ tower r n) :
    tower r n ^ k ≤ tower (r + 2) n := by
  have h4 : 4 ≤ tower r n := hn.trans (le_tower r n)
  calc tower r n ^ k ≤ (2 ^ tower r n) ^ k := Nat.pow_le_pow_left Nat.lt_two_pow_self.le _
    _ = 2 ^ (tower r n * k) := (pow_mul _ _ _).symm
    _ ≤ 2 ^ (tower r n * tower r n) := Nat.pow_le_pow_right two_pos (Nat.mul_le_mul_left _ hk)
    _ ≤ 2 ^ 2 ^ tower r n := Nat.pow_le_pow_right two_pos (sq_le_two_pow h4)

/-! ### The sequence of marks -/

theorem two_mul_mark_le (j : ℕ) : 2 * mark j ≤ mark (j + 1) := by
  have h1 : tower 1 (mark j) ≤ mark (j + 1) := tower_mono_left _ (by omega : 1 ≤ j + 3)
  have h2 : 4 ≤ mark j ∧ 2 * mark j ≤ 2 ^ mark j := by
    have h16 : 16 ≤ mark j := by
      induction j with
      | zero => exact le_rfl
      | succ j ih =>
        exact (ih (tower_mono_left _ (by omega : 1 ≤ j + 3))).trans (le_tower (j + 3) _)
    refine ⟨by omega, ?_⟩
    have := sq_le_two_pow (n := mark j) (by omega)
    nlinarith
  exact h2.2.trans h1

theorem sixteen_mul_le_mark (j : ℕ) : 16 * 2 ^ j ≤ mark j := by
  induction j with
  | zero => exact le_rfl
  | succ j ih =>
    rw [pow_succ]
    have := two_mul_mark_le j
    omega

theorem sixteen_le_mark (j : ℕ) : 16 ≤ mark j :=
  (Nat.le_mul_of_pos_right 16 (Nat.two_pow_pos j)).trans (sixteen_mul_le_mark j)

theorem mark_strictMono : StrictMono mark := strictMono_nat_of_lt_succ fun j ↦ by
  have := two_mul_mark_le j
  have := sixteen_le_mark j
  omega

private theorem cube_le (j : ℕ) : (j + 1) ^ 3 ≤ 16 * 2 ^ j := by
  induction j with
  | zero => decide
  | succ j ih =>
    rcases Nat.lt_or_ge j 3 with h | h
    · obtain rfl | rfl | rfl : j = 0 ∨ j = 1 ∨ j = 2 := by omega
      all_goals decide
    · have : (j + 1 + 1) ^ 3 ≤ 2 * (j + 1) ^ 3 := by
        obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h
        ring_nf
        nlinarith
      rw [pow_succ 2]
      omega

/-- **All earlier alphabets together are negligible.** -/
theorem eventually_prod_pow_le (r a : ℕ) :
    ∀ᶠ j in atTop, ((∏ k ∈ Finset.range j, tower r (mark k)) ^ j) ^ a ≤ mark j := by
  filter_upwards [eventually_ge_atTop (r + a + 1)] with j hj
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
  have h4 : 4 ≤ mark i := le_trans (by decide) (sixteen_le_mark i)
  have hp : ∏ k ∈ Finset.range (i + 1), tower r (mark k) ≤ tower r (mark i) ^ (i + 1) := by
    refine (Finset.prod_le_pow_card _ _ _ fun k hk ↦ tower_mono_right r
      (mark_strictMono.monotone (Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)))).trans_eq ?_
    rw [Finset.card_range]
  have he : (i + 1) * (i + 1) * a ≤ tower r (mark i) := by
    refine le_trans ?_ (((cube_le i).trans (sixteen_mul_le_mark i)).trans (le_tower r _))
    rw [pow_succ, pow_two]
    exact Nat.mul_le_mul_left _ (by omega)
  calc ((∏ k ∈ Finset.range (i + 1), tower r (mark k)) ^ (i + 1)) ^ a
      ≤ ((tower r (mark i) ^ (i + 1)) ^ (i + 1)) ^ a :=
        Nat.pow_le_pow_left (Nat.pow_le_pow_left hp _) _
    _ = tower r (mark i) ^ ((i + 1) * (i + 1) * a) := by
        rw [← pow_mul, ← pow_mul, Nat.mul_assoc]
    _ ≤ tower (r + 2) (mark i) := tower_pow_le h4 he
    _ ≤ mark (i + 1) := tower_mono_left _ (by omega : r + 2 ≤ i + 3)

/-! ### Widths -/

theorem width_pow_le {a : ℕ} (ha : a ≠ 0) (j : ℕ) : width a j ^ a ≤ mark j :=
  Nat.findGreatest_spec (P := fun x ↦ x ^ a ≤ mark j) (Nat.zero_le _)
    (by simp [ha])

theorem le_width {a : ℕ} (ha : a ≠ 0) {x j : ℕ} (h : x ^ a ≤ mark j) : x ≤ width a j :=
  Nat.le_findGreatest ((Nat.le_self_pow ha x).trans h) h

theorem le_width_iff {a : ℕ} (ha : a ≠ 0) {x j : ℕ} : x ≤ width a j ↔ x ^ a ≤ mark j :=
  ⟨fun h ↦ (Nat.pow_le_pow_left h a).trans (width_pow_le ha j), le_width ha⟩

theorem one_le_width {a : ℕ} (ha : a ≠ 0) (j : ℕ) : 1 ≤ width a j :=
  le_width ha (by rw [one_pow]; exact le_trans (by decide) (sixteen_le_mark j))

theorem width_mono {a : ℕ} (ha : a ≠ 0) : Monotone (width a) := fun _ _ h ↦
  le_width ha ((width_pow_le ha _).trans (mark_strictMono.monotone h))

/-- Smaller roots have larger exponents. -/
theorem width_anti {a b : ℕ} (ha : a ≠ 0) (h : a ≤ b) (j : ℕ) : width b j ≤ width a j :=
  le_width ha ((Nat.pow_le_pow_right (one_le_width (by omega) j) h).trans
    (width_pow_le (by omega) j))

/-- The powers of a width are widths. -/
theorem width_mul_pow_le {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) (j : ℕ) :
    width (a * b) j ^ b ≤ width a j :=
  le_width ha (by
    rw [← pow_mul, Nat.mul_comm b a]
    exact width_pow_le (Nat.mul_ne_zero ha hb) j)

/-- The widths tend to infinity. -/
theorem tendsto_width {a : ℕ} (ha : a ≠ 0) : Tendsto (width a) atTop atTop :=
  tendsto_atTop_atTop.mpr fun b ↦ ⟨b ^ a, fun _ hj ↦
    le_width ha (hj.trans (mark_strictMono.le_apply))⟩

/-- **Earlier alphabets are below every width.** -/
theorem eventually_prod_le_width (r : ℕ) {a : ℕ} (ha : a ≠ 0) :
    ∀ᶠ j in atTop, (∏ k ∈ Finset.range j, tower r (mark k)) ^ j ≤ width a j :=
  (eventually_prod_pow_le r a).mono fun _ h ↦ le_width ha h

/-! ### Computability -/

theorem primrec_tower : Primrec₂ tower := by
  have h2 : Primrec fun n : ℕ ↦ 2 ^ n :=
    (Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2) .id
  have h : Primrec₂ fun n r : ℕ ↦ tower r n :=
    (Primrec.nat_rec (f := fun n : ℕ ↦ n) (g := fun _ p ↦ 2 ^ p.2) .id
      (h2.comp (Primrec.snd.comp .snd))).of_eq fun n r ↦ by
        induction r with
        | zero => rfl
        | succ r ih => exact congrArg (2 ^ ·) ih
  exact h.swap

theorem primrec_mark : Primrec mark :=
  (Primrec.nat_rec₁ 16 (f := fun j n ↦ tower (j + 3) n) (primrec_tower.comp
    (Primrec.nat_add.comp .fst (.const 3)) .snd)).of_eq fun j ↦ by
      induction j with
      | zero => rfl
      | succ j ih => exact congrArg (tower (j + 3)) ih

theorem primrec_width (a : ℕ) : Primrec (width a) := by
  have h : PrimrecRel fun j x : ℕ ↦ x ^ a ≤ mark j := Primrec.nat_le.comp
    ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp .snd (.const a)) (primrec_mark.comp .fst)
  exact Primrec.nat_findGreatest primrec_mark h

/-! ### Alphabets -/

namespace Small

variable {H K : ℕ → ℕ}

theorem mono (h : Small H) (hK : ∀ j, K j ≤ H j) : Small K :=
  let ⟨r, hr⟩ := h
  ⟨r, fun j ↦ (hK j).trans (hr j)⟩

theorem mark : Small mark := ⟨0, fun _ ↦ le_rfl⟩

theorem width {a : ℕ} : Small (width a) := ⟨0, fun _ ↦ Nat.findGreatest_le _⟩

theorem const (c : ℕ) : Small fun _ ↦ c := by
  refine ⟨c, fun j ↦ ?_⟩
  induction c with
  | zero => exact Nat.zero_le _
  | succ c ih => exact Nat.succ_le_of_lt (ih.trans_lt Nat.lt_two_pow_self)

theorem max (h : Small H) (h' : Small K) : Small fun j ↦ Max.max (H j) (K j) :=
  let ⟨r, hr⟩ := h
  let ⟨s, hs⟩ := h'
  ⟨Max.max r s, fun j ↦ max_le ((hr j).trans (tower_mono_left _ (le_max_left r s)))
    ((hs j).trans (tower_mono_left _ (le_max_right r s)))⟩

/-- Powers of alphabets, in particular the alphabets of words and of lists. -/
theorem pow (h : Small H) (h' : Small K) : Small fun j ↦ H j ^ K j := by
  obtain ⟨r, hr⟩ := h.max h'
  refine ⟨r + 2, fun j ↦ ?_⟩
  have hr := max_le_iff.mp (hr j)
  have h4 : 4 ≤ EightModels.mark j := le_trans (by decide) (sixteen_le_mark j)
  have h1 : 1 ≤ tower r (EightModels.mark j) := le_trans (by omega) (le_tower _ _)
  exact ((Nat.pow_le_pow_left hr.1 _).trans (Nat.pow_le_pow_right h1 hr.2)).trans
    (tower_pow_le h4 le_rfl)

/-- Products of alphabets. -/
theorem mul (h : Small H) (h' : Small K) : Small fun j ↦ H j * K j :=
  ((h.max h').pow (const 2)).mono fun j ↦ by
    rw [pow_two]
    exact Nat.mul_le_mul (le_max_left _ _) (le_max_right _ _)

/-- The alphabets of subsets. -/
theorem two_pow (h : Small H) : Small fun j ↦ 2 ^ H j := (const 2).pow h

end Small

end TopologyByExample.Forcing.EightModels
