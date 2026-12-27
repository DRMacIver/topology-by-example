/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Fin.Basic
public import Mathlib.Data.Fintype.Pi
public import TopologyByExample.Theorems.PresentationWeights.Link

/-!
# Indexed pieces and link circuits

Compare cyclic readings at distinct indexed positions. We derive
piece-count bounds from ratios, give finite decisions for the
conditions and provide shortcuts for common examples.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology.Identities

/-! ## Pieces and cyclic readings of a group presentation

Pieces are common initial segments starting at distinct indexed
occurrences in the symmetrized words. A proper power or duplicate
relator gives a whole reading as one piece. We keep the count of pieces
in a segmentation and derive the usual ratio criterion.
-/

section

open Function

variable {I J : Type} {W : J → List (I × Bool)}

namespace Flag

/-- Length of the cyclic reading. -/
def size (x : Flag W) := (W x.1.1).length

theorem size_pos (x : Flag W) : 0 < size x := x.1.2.pos

@[simp]
theorem size_next (x : Flag W) : size (next x) = size x := rfl

@[simp]
theorem size_iterate (x : Flag W) (n : ℕ) : size (next^[n] x) = size x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', size_next, ih]

/-- The next n sides in the two cyclic readings have the same letters. -/
def Common (x y : Flag W) (n : ℕ) : Prop :=
  ∀ i < n, symbol (next^[i] x) = symbol (next^[i] y)

/-- A nonempty piece at the indicated occurrence. -/
def Piece (x : Flag W) (n : ℕ) : Prop :=
  0 < n ∧ n ≤ size x ∧ ∃ y : Flag W, y ≠ x ∧ n ≤ size y ∧ Common x y n

/-- A segmentation of n successive letters into c pieces without
cancellation. -/
inductive Parts : Flag W → ℕ → ℕ → Prop
  | empty (x : Flag W) : Parts x 0 0
  | cons {x : Flag W} {m n c : ℕ} (h : Piece x m) (p : Parts (next^[m] x) n c) :
      Parts x (m + n) (c + 1)

namespace Parts

theorem single {x : Flag W} {n : ℕ} (h : Piece x n) : Parts x n 1 :=
  .cons h (.empty _)

theorem snoc {x : Flag W} {n c m : ℕ} (p : Parts x n c) (h : Piece (next^[n] x) m) :
    Parts x (n + m) (c + 1) := by
  induction p with
  | empty =>
    rw [zero_add]
    exact single h
  | @cons x i j c hi p ih =>
    rw [Nat.add_assoc]
    apply cons hi
    apply ih
    rwa [← iterate_add_apply, Nat.add_comm j]

end Parts

end Flag

namespace Cancellation

open TopologyByExample.PresentationHomology.Identities.Flag

/-- All relators are nonempty and cyclically reduced. -/
def Cyclic (W : J → List (I × Bool)) : Prop :=
  (∀ j, 0 < (W j).length) ∧ (∀ x : Flag W, symbol x ≠ flip (symbol (prev x)))

/-- The C(p) condition on indexed symmetrized relators. -/
def C (W : J → List (I × Bool)) (p : ℕ) : Prop :=
  ∀ (x : Flag W) (c : ℕ), Parts x (size x) c → p ≤ c

/-- The C′(1/d) bound on lengths of pieces. -/
def Ratio (W : J → List (I × Bool)) (d : ℕ) : Prop :=
  ∀ (x : Flag W) (n : ℕ), Piece x n → d * n < size x

/-- No reduced link circuit of length 3 through q−1. -/
def T (W : J → List (I × Bool)) (q : ℕ) : Prop :=
  ∀ n : ℕ, 3 ≤ n → n < q → ∀ l : Fin n → Flag W, Circuit l → False

variable {p q d n c : ℕ}

theorem C.mono (h : C W p) (hp : q ≤ p) : C W q := fun x n hn ↦ hp.trans (h x n hn)

theorem T.mono (h : T W p) (hp : q ≤ p) : T W q :=
  fun _ hn hq ↦ h _ hn (hq.trans_le hp)

theorem t_three (W : J → List (I × Bool)) : T W 3 := fun _ h hn ↦ (hn.not_ge h).elim

theorem C.not_whole (h : C W p) (hp : 2 ≤ p) (x : Flag W) : ¬ Piece x (size x) :=
  fun e ↦ (show ¬ 2 ≤ 1 by decide) (hp.trans (h _ _ (Parts.single e)))

/-- A cyclic match within the first reading cannot overrun the second
reading, since that would make the second one a piece. -/
theorem C.piece (h : C W p) (hp : 2 ≤ p) {x y : Flag W} (hne : y ≠ x)
    (hn : 0 < n) (hx : n ≤ size x) (he : Common x y n) : Piece x n := by
  refine ⟨hn, hx, y, hne, ?_, he⟩
  by_contra! hy
  exact h.not_whole hp y ⟨size_pos y, le_rfl, x, hne.symm, hy.le.trans hx,
    fun i hi ↦ (he i (hi.trans hy)).symm⟩

private theorem sum_ratio (h : Ratio W d) {x : Flag W} (r : Parts x n c) :
    d * n + c ≤ c * size x := by
  induction r with
  | empty => simp
  | @cons x m n c he _ ih =>
    rw [size_iterate] at ih
    have := h x m he
    rw [Nat.mul_add, Nat.add_mul, Nat.one_mul]
    omega

theorem Ratio.count (h : Ratio W d) : C W (d + 1) := by
  intro x c r
  have hc := sum_ratio h r
  by_contra! he
  have hle := Nat.mul_le_mul_right (size x) (Nat.le_of_lt_succ he)
  have hz : c ≠ 0 := by
    rintro rfl
    have he : size x = 0 := by
      generalize size x = m at r ⊢
      cases r
      rfl
    exact (size_pos x).ne' he
  omega

/-- No repeated directed consecutive pair in the symmetrized words. -/
def UniquePairs (W : J → List (I × Bool)) : Prop :=
  ∀ x y : Flag W, symbol x = symbol y → symbol (next x) = symbol (next y) → x = y

theorem UniquePairs.length (h : UniquePairs W) {x : Flag W} (e : Piece x n) : n = 1 := by
  obtain ⟨hp, _, y, hne, _, he⟩ := e
  by_contra hn
  exact hne (h y x (he 0 hp).symm (he 1 (by omega)).symm)

theorem UniquePairs.ratio (h : UniquePairs W) (hl : ∀ j, d < (W j).length) : Ratio W d := by
  intro x n he
  rw [h.length he, mul_one]
  exact hl _

theorem UniquePairs.count (h : UniquePairs W) (hl : ∀ j, p ≤ (W j).length) : C W p := by
  cases p with
  | zero => exact fun _ _ _ ↦ Nat.zero_le _
  | succ p => exact (h.ratio (d := p) hl).count

end Cancellation

end

/-! ## Finite tests of piece counts and link circuits

On finite presentations the hypotheses can be decided by recursive
segmentation and a bounded search in the directed link. Shortcuts for
two-coloured links and presentations with repeated letters make it
easy to verify and attain the lower bounds in examples.
-/

section

open Function

variable {I J : Type} {W : J → List (I × Bool)}

namespace Flag

theorem Parts.zero_iff {x : Flag W} {n : ℕ} : Parts x n 0 ↔ n = 0 := by
  constructor
  · intro h
    cases h
    rfl
  · rintro rfl
    exact .empty _

theorem Parts.succ_iff {x : Flag W} {n c : ℕ} :
    Parts x n (c + 1) ↔
      ∃ i < n, Piece x (i + 1) ∧ Parts (next^[i + 1] x) (n - (i + 1)) c := by
  constructor
  · intro h
    cases h with
    | @cons _ m n _ hp ht =>
      obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp.1.ne'
      exact ⟨i, by omega, hp, by rwa [Nat.add_sub_cancel_left]⟩
  · rintro ⟨i, hi, hp, ht⟩
    have e := Parts.cons hp ht
    rwa [Nat.add_sub_of_le hi] at e

section

variable [DecidableEq I] [DecidableEq J] [Fintype J]

instance decCommon (x y : Flag W) (n : ℕ) : Decidable (Common x y n) := by
  unfold Common
  infer_instance

instance decPiece (x : Flag W) (n : ℕ) : Decidable (Piece x n) := by
  unfold Piece
  infer_instance

instance decParts (x : Flag W) (n : ℕ) : ∀ c : ℕ, Decidable (Parts x n c)
  | 0 => decidable_of_iff _ Parts.zero_iff.symm
  | c + 1 =>
    have := fun (z : Flag W) (m : ℕ) ↦ decParts z m c
    decidable_of_iff _ Parts.succ_iff.symm

instance decCircuit {n : ℕ} (l : Fin n → Flag W) : Decidable (Circuit l) := by
  unfold Circuit
  infer_instance

end

end Flag

namespace Cancellation

open TopologyByExample.PresentationHomology.Identities.Flag

section

variable [DecidableEq I] [DecidableEq J] [Fintype J]

instance decCyclic (W : J → List (I × Bool)) : Decidable (Cyclic W) := by
  unfold Cyclic
  infer_instance

instance decUniquePairs (W : J → List (I × Bool)) : Decidable (UniquePairs W) := by
  unfold UniquePairs
  infer_instance

instance decT (W : J → List (I × Bool)) (q : ℕ) : Decidable (T W q) :=
  decidable_of_iff (∀ n < q, 3 ≤ n → ∀ l : Fin n → Flag W, ¬ Circuit l)
    ⟨fun h n he hn ↦ h n hn he, fun h n hn he ↦ h n he hn⟩

instance decC (W : J → List (I × Bool)) (p : ℕ) : Decidable (C W p) :=
  decidable_of_iff (∀ x : Flag W, ∀ c < p, ¬ Parts x (size x) c)
    ⟨fun h x c hc ↦ le_of_not_gt fun he ↦ h x c he hc,
      fun h x c hc e ↦ hc.not_ge (h x c e)⟩

instance decRatio (W : J → List (I × Bool)) (d : ℕ) : Decidable (Ratio W d) :=
  decidable_of_iff (∀ x : Flag W, ∀ n ≤ size x, Piece x n → d * n < size x)
    ⟨fun h x n e ↦ h x n e.2.1 e, fun h x n _ ↦ h x n⟩

end

/-- The consecutive letters at every corner have different colours. -/
def Alternates (W : J → List (I × Bool)) (f : I → Bool) : Prop :=
  ∀ x : Flag W, color f x ≠ color f (prev x)

variable {f : I → Bool}

private theorem Alternates.step (h : Alternates W f) {x y : Flag W}
    (he : Hop x y) : color f x ≠ color f y := by
  unfold color
  rw [he.1]
  exact h x

private theorem no_triangle {x y z : Bool} (a : x ≠ y) (b : y ≠ z) (c : z ≠ x) : False := by
  cases x <;> cases y <;> cases z <;> simp_all

theorem Alternates.four (h : Alternates W f) : T W 4 := by
  intro n hn he p hp
  obtain rfl : n = 3 := by omega
  exact no_triangle (x := color f (p 0)) (y := color f (p 1)) (z := color f (p 2))
    (h.step (hp 0)) (h.step (hp 1)) (h.step (hp 2))

/-- Every signed letter occurs at another indexed position too. -/
def Repeats (W : J → List (I × Bool)) : Prop :=
  ∀ x : Flag W, ∃ y : Flag W, y ≠ x ∧ symbol x = symbol y

theorem Repeats.parts (h : Repeats W) (x : Flag W) (n : ℕ) : Parts x n n := by
  induction n with
  | zero => exact Parts.empty _
  | succ n ih =>
    apply ih.snoc
    obtain ⟨y, hne, he⟩ := h (next^[n] x)
    refine ⟨Nat.zero_lt_one, size_pos _, y, hne, size_pos _, ?_⟩
    intro i hi
    obtain rfl := Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ hi)
    exact he

theorem Repeats.bound (h : Repeats W) {p : ℕ} (hc : C W p) (x : Flag W) :
    p ≤ size x := hc x _ (h.parts x _)

end Cancellation

end

end TopologyByExample.PresentationHomology.Identities
