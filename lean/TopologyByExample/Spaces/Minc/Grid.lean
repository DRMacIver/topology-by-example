/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Data.ZMod.Basic

/-!
# Parity cochains on a double grid

Elementary cochain calculations for two squares glued at the boundary
give a finite bound on the number of independent crossings supported
by a fixed coarse subdivision.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Minc

/-! ## Parity cochains on square grids

Work in characteristic two. A grid has horizontal edges pointing right
and vertical edges pointing up. The two paths from the lower left to
the upper right corner give its elementary cup product.
-/

section

open Finset

/-- Coefficients for parity counts. -/
abbrev F := ZMod 2

theorem twice : ∀ x : F, x + x = 0 := by decide

theorem cancel : ∀ x y : F, x + (x + y) = y := by decide

theorem cancel_right : ∀ x y : F, x + y + y = x := by decide

theorem cancel_cross : ∀ x y : F, x + y + x = y := by decide

theorem sum_pairs : ∀ a b c : F, a + b + (b + c) = a + c := by decide

namespace Grid

variable {X : Type*}

/-- Index both directions by natural numbers, using only finite initial segments. -/
abbrev Net (X : Type*) := ℕ → ℕ → X

/-- Vertices on two grids of the same size. -/
abbrev Pair (X : Type*) := Bool → Net X

/-- An edge value as a function of its two endpoints. -/
abbrev Edge (X : Type*) := X → X → F

/-- A square value in order lower left, lower right, upper left, upper right. -/
abbrev Cell (X : Type*) := X → X → X → X → F

/-- A coboundary. -/
def diff (p : X → F) : Edge X := fun a b ↦ p a + p b

/-- The boundary sum of an edge cochain. -/
def curl (A : Edge X) : Cell X := fun a b c d ↦ A a b + A c d + (A a c + A b d)

/-- The product of two edge cochains. -/
def cup (A B : Edge X) : Cell X := fun a b c d ↦ A a b * B b d + A a c * B c d

theorem curl_diff (p : X → F) (a b c d : X) : curl (diff p) a b c d = 0 := by
  unfold curl diff
  rw [add_add_add_comm (p a) (p b), twice]

theorem diff_eq_zero {p : X → F} {a b : X} (h : p a = p b) : diff p a b = 0 := by
  rw [diff, h, twice]

theorem cup_diff_left (p : X → F) (B : Edge X) (a b c d : X) :
    cup (diff p) B a b c d =
      curl (fun x y ↦ p x * B x y) a b c d + p a * curl B a b c d := by
  simp only [cup, curl, diff]
  generalize p a = u
  generalize p b = v
  generalize p c = w
  generalize B a b = i
  generalize B a c = j
  generalize B c d = k
  generalize B b d = l
  revert u v w i j k l
  decide

theorem cup_add_left (A B C : Edge X) (a b c d : X) :
    cup (A + B) C a b c d = cup A C a b c d + cup B C a b c d := by
  simp only [cup, Pi.add_apply, add_mul, add_add_add_comm (A a b * C b d)]

theorem curl_add (A B : Edge X) (a b c d : X) :
    curl (A + B) a b c d = curl A a b c d + curl B a b c d := by
  simp only [curl, Pi.add_apply]
  ac_rfl

/-- Read a square of a grid. -/
def cell (P : Cell X) (g : Net X) (i j : ℕ) :=
  P (g i j) (g (i + 1) j) (g i (j + 1)) (g (i + 1) (j + 1))

/-- Sum a square array of values. -/
def total (n : ℕ) (f : Net F) := ∑ i ∈ range n, ∑ j ∈ range n, f i j

/-- Sum over the two sheets. -/
def both (n : ℕ) (g : Pair X) (P : Cell X) :=
  total n (cell P (g false)) + total n (cell P (g true))

theorem total_congr {n : ℕ} {f g : Net F}
    (h : ∀ i < n, ∀ j < n, f i j = g i j) : total n f = total n g := by
  exact sum_congr rfl fun i hi ↦ sum_congr rfl fun j hj ↦ h i (mem_range.mp hi) j (mem_range.mp hj)

theorem both_congr {n : ℕ} {g : Pair X} {P Q : Cell X}
    (h : ∀ s, ∀ i < n, ∀ j < n, cell P (g s) i j = cell Q (g s) i j) :
    both n g P = both n g Q :=
  congrArg₂ (· + ·) (total_congr (h false)) (total_congr (h true))

theorem both_add (n : ℕ) (g : Pair X) (P Q : Cell X) :
    both n g (P + Q) = both n g P + both n g Q := by
  simp only [both, total, cell, Pi.add_apply, sum_add_distrib]
  ac_rfl

theorem both_zero (n : ℕ) (g : Pair X) : both n g 0 = 0 := by
  simp [both, total, cell]

theorem both_add_cup (n : ℕ) (g : Pair X) (A B C : Edge X) :
    both n g (cup (A + B) C) = both n g (cup A C) + both n g (cup B C) := by
  rw [← both_add]
  exact both_congr fun _ _ _ _ _ ↦ cup_add_left _ _ _ _ _ _ _

theorem telescope (n : ℕ) (p : ℕ → F) :
    ∑ i ∈ range n, (p i + p (i + 1)) = p 0 + p n := by
  induction n with
  | zero => simp [twice]
  | succ n ih => rw [sum_range_succ, ih, sum_pairs]

/-- Horizontal edges of one row. -/
def hor (A : Edge X) (g : Net X) (j i : ℕ) := A (g i j) (g (i + 1) j)

/-- Vertical edges of one column. -/
def ver (A : Edge X) (g : Net X) (i j : ℕ) := A (g i j) (g i (j + 1))

/-- Boundary sums over a grid cancel on internal edges. -/
theorem stokes (n : ℕ) (h v : ℕ → ℕ → F) :
    total n (fun i j ↦ h j i + h (j + 1) i + (v i j + v (i + 1) j)) =
      (∑ i ∈ range n, (h 0 i + h n i)) + ∑ j ∈ range n, (v 0 j + v n j) := by
  let H (i j) := h j i + h (j + 1) i
  let V (i j) := v i j + v (i + 1) j
  have e : total n (fun i j ↦ H i j + V i j) = total n H + total n V := by
    simp only [total, sum_add_distrib]
  refine e.trans (congrArg₂ (· + ·) ?_ ?_)
  · exact sum_congr rfl fun i _ ↦ telescope n (fun j ↦ h j i)
  rw [total, sum_comm]
  exact sum_congr rfl fun j _ ↦ telescope n (fun i ↦ v i j)

/-- Two grids with common boundary. -/
def Matched (n : ℕ) (g : Pair X) :=
  ∀ i ≤ n, ∀ j ≤ n, i = 0 ∨ i = n ∨ j = 0 ∨ j = n → g false i j = g true i j

theorem both_curl {n : ℕ} {g : Pair X} (h : Matched n g) (A : Edge X) :
    both n g (curl A) = 0 := by
  have e (s) : total n (cell (curl A) (g s)) =
      (∑ i ∈ range n, (hor A (g s) 0 i + hor A (g s) n i)) +
       ∑ j ∈ range n, (ver A (g s) 0 j + ver A (g s) n j) :=
    stokes n (hor A (g s)) (ver A (g s))
  suffices total n (cell (curl A) (g false)) = total n (cell (curl A) (g true)) by
    rw [both, this, twice]
  rw [e, e]
  refine congrArg₂ (· + ·) (sum_congr rfl ?_) (sum_congr rfl ?_)
  · intro i hi
    have hi' : i < n := mem_range.mp hi
    simp only [hor, h i hi'.le 0 (Nat.zero_le _) (by simp), h i hi'.le n le_rfl (by simp),
      h (i + 1) hi' 0 (Nat.zero_le _) (by simp), h (i + 1) hi' n le_rfl (by simp)]
  intro j hj
  have hj' : j < n := mem_range.mp hj
  simp only [ver, h 0 (Nat.zero_le _) j hj'.le (by simp), h n le_rfl j hj'.le (by simp),
    h 0 (Nat.zero_le _) (j + 1) hj' (by simp), h n le_rfl (j + 1) hj' (by simp)]

end Grid

end

/-! ## Primitives on rectangular grids

A closed edge cochain admits a primitive normalized at the lower left.
If its sums along the sides vanish then all four corners have value
zero. One can compute a product with a closed cochain from edge data.
-/

section

open Finset

namespace Grid

variable {X : Type*} {n : ℕ} {A B : Edge X} {g : Net X}

/-- All elementary boundary sums vanish. -/
def Closed (n : ℕ) (A : Edge X) (g : Net X) :=
  ∀ i < n, ∀ j < n, cell (curl A) g i j = 0

/-- All horizontal and vertical edges have value zero. -/
def Vanishes (n : ℕ) (A : Edge X) (g : Net X) :=
  ∀ j ≤ n, ∀ i < n, hor A g j i = 0 ∧ ver A g j i = 0

theorem Closed.add (h : Closed n A g) (k : Closed n B g) : Closed n (A + B) g := by
  intro i hi j hj
  change curl _ _ _ _ _ = _
  rw [curl_add]
  exact (congrArg₂ (· + ·) (h i hi j hj) (k i hi j hj)).trans (add_zero _)

theorem Vanishes.add (h : Vanishes n A g) (k : Vanishes n B g) : Vanishes n (A + B) g := by
  intro j hj i hi
  obtain ⟨h₁, h₂⟩ := h j hj i hi
  obtain ⟨k₁, k₂⟩ := k j hj i hi
  exact ⟨(congrArg₂ (· + ·) h₁ k₁).trans (add_zero _),
    (congrArg₂ (· + ·) h₂ k₂).trans (add_zero _)⟩

theorem Vanishes.closed (h : Vanishes n A g) : Closed n A g := by
  intro i hi j hj
  change hor A g j i + hor A g (j + 1) i + (ver A g i j + ver A g (i + 1) j) = 0
  rw [(h j hj.le i hi).1, (h (j + 1) hj i hi).1, (h i hi.le j hj).2, (h (i + 1) hi j hj).2,
    add_zero, add_zero]

/-- Partial sums along an oriented line. -/
def acc (x : ℕ → F) (n : ℕ) := ∑ i ∈ range n, x i

theorem acc_succ (x : ℕ → F) (i : ℕ) : acc x (i + 1) = acc x i + x i :=
  sum_range_succ _ _

theorem acc_zero (x : ℕ → F) : acc x 0 = 0 := by simp [acc]

theorem acc_diff {x p : ℕ → F} (h : ∀ i < n, x i = p i + p (i + 1)) :
    acc x n = p 0 + p n :=
  (sum_congr rfl fun i hi ↦ h i (mem_range.mp hi)).trans (telescope n p)

/-- Integrate along the bottom row and then up the column. -/
def primitive (A : Edge X) (g : Net X) (i j : ℕ) :=
  acc (hor A g 0) i + acc (ver A g i) j

theorem primitive_ver (A : Edge X) (g : Net X) (i j : ℕ) :
    ver A g i j = primitive A g i j + primitive A g i (j + 1) := by
  rw [primitive, primitive, acc_succ _ j, ← add_assoc (acc _ i) (acc _ j) (ver _ _ i j), cancel]

theorem primitive_hor (h : Closed n A g) (i : ℕ) (hi : i < n) (j : ℕ) (hj : j ≤ n) :
    hor A g j i = primitive A g i j + primitive A g (i + 1) j := by
  induction j with
  | zero =>
    simp only [primitive, acc_zero, add_zero, acc_succ, cancel]
  | succ j ih =>
    have e : hor A g j i + hor A g (j + 1) i +
        (ver A g i j + ver A g (i + 1) j) = 0 := h i hi j hj
    rw [ih (Nat.le_of_succ_le hj), primitive_ver, primitive_ver] at e
    generalize primitive A g i j = a at e
    generalize primitive A g (i + 1) j = b at e
    generalize primitive A g i (j + 1) = c at *
    generalize primitive A g (i + 1) (j + 1) = d at *
    generalize hor A g (j + 1) i = k at *
    revert a b c d k
    decide

/-- Integral of a product of increments along one side. -/
def along (n : ℕ) (a b : ℕ → F) :=
  ∑ i ∈ range n, acc a i * b i

/-- The four total increments of A vanish. -/
def Balanced (n : ℕ) (A : Edge X) (g : Net X) :=
  acc (hor A g 0) n = 0 ∧ acc (hor A g n) n = 0 ∧
    acc (ver A g 0) n = 0 ∧ acc (ver A g n) n = 0

theorem along_primitive {a p : ℕ → F} (b : ℕ → F) (h : ∀ i < n, a i = p i + p (i + 1))
    (h0 : p 0 = 0) : along n a b = ∑ i ∈ range n, p i * b i := by
  refine sum_congr rfl fun i hi ↦ ?_
  rw [acc_diff (p := p) (fun j hj ↦ h j (hj.trans (mem_range.mp hi))), h0, zero_add]

theorem primitive_cell (ha : Closed n A g) (hb : Closed n B g)
    (i) (hi : i < n) (j) (hj : j < n) :
    cell (cup A B) g i j =
      primitive A g i j * hor B g j i + primitive A g i (j + 1) * hor B g (j + 1) i +
      (primitive A g i j * ver B g i j + primitive A g (i + 1) j * ver B g (i + 1) j) := by
  have e : hor B g j i + hor B g (j + 1) i + (ver B g i j + ver B g (i + 1) j) = 0 :=
    hb i hi j hj
  change hor A g j i * ver B g (i + 1) j + ver A g i j * hor B g (j + 1) i = _
  rw [primitive_hor ha i hi j hj.le, primitive_ver A g]
  generalize primitive A g i j = a
  generalize primitive A g (i + 1) j = b
  generalize primitive A g i (j + 1) = c
  generalize hor B g j i = d at *
  generalize hor B g (j + 1) i = t at *
  generalize ver B g i j = u at *
  generalize ver B g (i + 1) j = v at *
  revert a b c d t u v
  decide

/-- Product sum expressed by the four sides of the grid. -/
theorem product_formula (ha : Closed n A g) (hb : Closed n B g) (e : Balanced n A g) :
    total n (cell (cup A B) g) =
      along n (hor A g 0) (hor B g 0) + along n (hor A g n) (hor B g n) +
      (along n (ver A g 0) (ver B g 0) + along n (ver A g n) (ver B g n)) := by
  have h (j) (hj : j ≤ n) (z : primitive A g 0 j = 0) :
      along n (hor A g j) (hor B g j) = ∑ i ∈ range n, primitive A g i j * hor B g j i :=
    along_primitive (p := fun i ↦ primitive A g i j) _ (fun i hi ↦ primitive_hor ha i hi j hj) z
  have v (i) (z : primitive A g i 0 = 0) :
      along n (ver A g i) (ver B g i) = ∑ j ∈ range n, primitive A g i j * ver B g i j :=
    along_primitive (p := primitive A g i) _ (fun j _ ↦ primitive_ver _ _ _ j) z
  have z : primitive A g 0 0 = 0 := by rw [primitive, acc_zero, acc_zero, zero_add]
  rw [total_congr (primitive_cell ha hb), stokes n
    (fun j i ↦ primitive A g i j * hor B g j i) (fun i j ↦ primitive A g i j * ver B g i j),
    sum_add_distrib, sum_add_distrib, h 0 (Nat.zero_le n) z, v 0 z, h n le_rfl, v n]
  · rw [primitive, acc_zero, e.1, add_zero]
  rw [primitive, acc_zero, e.2.2.1, add_zero]

/-- Vanishing of either factor also suffices for the boundary calculation. -/
def Compatible (n : ℕ) (A B : Edge X) (g : Net X) :=
  Vanishes n A g ∨ Vanishes n B g ∨ Closed n A g ∧ Closed n B g

theorem product_local (h : Compatible n A B g) (e : Balanced n A g) :
    total n (cell (cup A B) g) =
      along n (hor A g 0) (hor B g 0) + along n (hor A g n) (hor B g n) +
      (along n (ver A g 0) (ver B g 0) + along n (ver A g n) (ver B g n)) := by
  rcases h with h | h | ⟨ha, hb⟩
  · have aux {a b : ℕ → F} (h : ∀ i < n, a i = 0) : along n a b = 0 := by
      apply sum_eq_zero
      intro i hi
      have v : acc a i = 0 := sum_eq_zero (fun j hj ↦ h j ((mem_range.mp hj).trans
        (mem_range.mp hi)))
      rw [v, zero_mul]
    rw [aux (fun i hi ↦ (h 0 (Nat.zero_le _) i hi).1), aux (fun i hi ↦ (h n le_rfl i hi).1),
      aux (fun i hi ↦ (h 0 (Nat.zero_le _) i hi).2), aux (fun i hi ↦ (h n le_rfl i hi).2),
      add_zero, add_zero]
    exact sum_eq_zero fun i hi ↦ sum_eq_zero fun j hj ↦ by
      change hor A g j i * ver B g (i + 1) j + ver A g i j * hor B g (j + 1) i = 0
      rw [(h j (mem_range.mp hj).le i (mem_range.mp hi)).1,
        (h i (mem_range.mp hi).le j (mem_range.mp hj)).2, zero_mul, zero_mul, add_zero]
  · have aux {a b : ℕ → F} (h : ∀ i < n, b i = 0) : along n a b = 0 :=
      sum_eq_zero fun i hi ↦ by rw [h i (mem_range.mp hi), mul_zero]
    rw [aux (fun i hi ↦ (h 0 (Nat.zero_le _) i hi).1), aux (fun i hi ↦ (h n le_rfl i hi).1),
      aux (fun i hi ↦ (h 0 (Nat.zero_le _) i hi).2), aux (fun i hi ↦ (h n le_rfl i hi).2),
      add_zero, add_zero]
    exact sum_eq_zero fun i hi ↦ sum_eq_zero fun j hj ↦ by
      change hor A g j i * ver B g (i + 1) j + ver A g i j * hor B g (j + 1) i = 0
      rw [(h (i + 1) (mem_range.mp hi) j (mem_range.mp hj)).2,
        (h (j + 1) (mem_range.mp hj) i (mem_range.mp hi)).1, mul_zero, mul_zero, add_zero]
  exact product_formula ha hb e

end Grid

end

/-! ## Cancellation after grouping small squares

Subdivide a grid into equal blocks. The local primitive calculation on
each block leaves an expression on the outside boundary only, which
cancels on a double square.
-/

section

open Finset

namespace Grid

variable {X : Type*} {n m : ℕ} {A B : Edge X} {g : Net X}

/-- The grid in block (i,j). -/
def block (m i j : ℕ) (g : Net X) : Net X :=
  fun a b ↦ g (i * m + a) (j * m + b)

theorem sum_blocks (n m : ℕ) (x : ℕ → F) :
    ∑ i ∈ range (n * m), x i = ∑ i ∈ range n, ∑ a ∈ range m, x (i * m + a) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.succ_mul, sum_range_add, sum_range_succ, ih]

theorem total_blocks (n m : ℕ) (P : Cell X) (g : Net X) :
    total (n * m) (cell P g) =
      total n (fun i j ↦ total m (cell P (block m i j g))) := by
  rw [total, sum_blocks]
  refine sum_congr rfl fun i _ ↦ ?_
  simp only [sum_blocks n m]
  rw [sum_comm]
  rfl

/-- Integral attached to an oriented side of a block. -/
def side (m : ℕ) (A B : Edge X) (p : ℕ → X) :=
  along m (fun i ↦ A (p i) (p (i + 1))) (fun i ↦ B (p i) (p (i + 1)))

theorem side_congr {p q : ℕ → X} (h : ∀ i ≤ m, p i = q i) :
    side m A B p = side m A B q := by
  unfold side along acc
  refine sum_congr rfl fun i hi ↦ congrArg₂ (fun a b : F ↦ a * b) (sum_congr rfl ?_) ?_
  · intro j hj
    have e := (mem_range.mp hj).trans (mem_range.mp hi)
    exact congrArg₂ A (h j e.le) (h _ e)
  exact congrArg₂ B (h i (mem_range.mp hi).le) (h _ (mem_range.mp hi))

/-- Horizontal integrals on block boundaries. -/
def across (m : ℕ) (A B : Edge X) (g : Net X) (j i : ℕ) :=
  side m A B fun k ↦ g (i * m + k) (j * m)

/-- Vertical integrals on block boundaries. -/
def upward (m : ℕ) (A B : Edge X) (g : Net X) (i j : ℕ) :=
  side m A B fun k ↦ g (i * m) (j * m + k)

theorem boundary (e : ∀ i < n, ∀ j < n, Balanced m A (block m i j g))
    (h : ∀ i < n, ∀ j < n, Compatible m A B (block m i j g)) :
    total (n * m) (cell (cup A B) g) =
      (∑ i ∈ range n, (across m A B g 0 i + across m A B g n i)) +
       ∑ j ∈ range n, (upward m A B g 0 j + upward m A B g n j) := by
  rw [total_blocks, ← stokes n (across m A B g) (upward m A B g)]
  refine total_congr fun i hi j hj ↦ ?_
  rw [product_local (h i hi j hj) (e i hi j hj)]
  simp only [across, upward, Nat.succ_mul]
  rfl

theorem block_le {i k : ℕ} (hi : i < n) (hk : k ≤ m) : i * m + k ≤ n * m :=
  calc
    _ ≤ i * m + m := Nat.add_le_add_left hk _
    _ = (i + 1) * m := (Nat.succ_mul ..).symm
    _ ≤ _ := Nat.mul_le_mul_right m hi

/-- Cancellation of products whenever the first cochain balances on every
block and the local conditions are satisfied. -/
theorem blocks_zero {s : Pair X} (hm : Matched (n * m) s)
    (e : ∀ b, ∀ i < n, ∀ j < n, Balanced m A (block m i j (s b)))
    (h : ∀ b, ∀ i < n, ∀ j < n, Compatible m A B (block m i j (s b))) :
    both (n * m) s (cup A B) = 0 := by
  suffices total (n * m) (cell (cup A B) (s false)) =
      total (n * m) (cell (cup A B) (s true)) by rw [both, this, twice]
  rw [boundary (e false) (h false), boundary (e true) (h true)]
  refine congrArg₂ (· + ·) (sum_congr rfl ?_) (sum_congr rfl ?_)
  · intro i hi
    refine congrArg₂ (· + ·) (side_congr ?_) (side_congr ?_)
    · intro k hk
      exact hm _ (block_le (mem_range.mp hi) hk) _ (by simp) (by simp)
    intro k hk
    exact hm _ (block_le (mem_range.mp hi) hk) _ le_rfl (by simp)
  intro j hj
  refine congrArg₂ (· + ·) (side_congr ?_) (side_congr ?_)
  · intro k hk
    exact hm _ (by simp) _ (block_le (mem_range.mp hj) hk) (by simp)
  intro k hk
  exact hm _ le_rfl _ (block_le (mem_range.mp hj) hk) (by simp)

end Grid

end

/-! ## A bound for collections of crossings

Store only the totals on the block edges. An identity matrix of pairings
would force all these signatures to be distinct, independently of the
size of the fine grid.
-/

section

open Finset

namespace Grid

variable {X : Type*} {n m : ℕ} {A B : Edge X} {g : Pair X}

/-- All the boundary data of one cochain at a fixed coarse scale. -/
abbrev Signature (n : ℕ) := Bool → Fin n → Fin n → F × F × F × F

/-- A finite family too large to admit an injective signature. -/
abbrev Indices (n : ℕ) := Fin (Fintype.card (Signature n) + 1)

/-- Record sums of the cochain along each of the four sides of every block. -/
def signature (n m : ℕ) (g : Pair X) (A : Edge X) : Signature n :=
  fun b i j ↦
    let w := block m i j (g b)
    (acc (hor A w 0) m, acc (hor A w m) m, acc (ver A w 0) m, acc (ver A w m) m)

theorem acc_pair {p q : ℕ → F} (h : acc p m = acc q m) :
    acc (fun i ↦ p i + q i) m = 0 := by
  unfold acc at *
  rw [sum_add_distrib, h, twice]

theorem balanced_of_eq (h : signature n m g A = signature n m g B) (b : Bool)
    (i : ℕ) (hi : i < n) (j : ℕ) (hj : j < n) :
    Balanced m (A + B) (block m i j (g b)) := by
  have e := congrFun (congrFun (congrFun h b) ⟨i, hi⟩) ⟨j, hj⟩
  simp only [signature, Prod.mk.injEq] at e
  exact ⟨acc_pair e.1, acc_pair e.2.1, acc_pair e.2.2.1, acc_pair e.2.2.2⟩

/-- Local compatibility forbids an identity matrix of pairings of arbitrary size. -/
theorem bound (hm : Matched (n * m) g) (A B : Indices n → Edge X)
    (hc : ∀ u v w b, ∀ i < n, ∀ j < n,
      Compatible m (A u + A v) (B w) (block m i j (g b)))
    (hd : ∀ u, both (n * m) g (cup (A u) (B u)) = 1)
    (ho : ∀ u v, u ≠ v → both (n * m) g (cup (A u) (B v)) = 0) : False := by
  obtain ⟨u, v, hne, he⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun i ↦ signature n m g (A i)) (by simp [Indices])
  have hz := blocks_zero hm (balanced_of_eq he) (hc u v v)
  rw [both_add_cup, ho u v hne, hd v, zero_add] at hz
  exact one_ne_zero hz

end Grid

end

/-! ## Changing the signs in a grid degree calculation

Two triples of sign labels have the same degree when every little cube
between the labelled grids has a constant sign in at least one direction.
Indeed the difference on one square is an explicit boundary sum.
-/

section

open Finset

namespace Grid

variable {X : Type*}

theorem cup_diff_right (A : Edge X) (p : X → F) (a b c d : X) :
    cup A (diff p) a b c d =
      curl (fun x y ↦ A x y * p y) a b c d + curl A a b c d * p d := by
  simp only [cup, curl, diff]
  generalize p b = v
  generalize p c = w
  generalize p d = u
  generalize A a b = i
  generalize A a c = j
  generalize A c d = k
  generalize A b d = l
  revert u v w i j k l
  decide

theorem diff_add (p q : X → F) : diff (p + q) = diff p + diff q := by
  funext a b
  exact add_add_add_comm _ _ _ _

theorem cup_add_right (A B C : Edge X) (a b c d : X) :
    cup A (B + C) a b c d = cup A B a b c d + cup A C a b c d := by
  simp only [cup, Pi.add_apply, mul_add, add_add_add_comm (A a b * B b d)]

/-- Sign calculation on one square. -/
def index (p q r : X → F) : Cell X :=
  fun a b c d ↦ p a * cup (diff q) (diff r) a b c d

/-- The boundary correction when changing the second and third coordinates. -/
def delta (q r q' r' : X → F) : Edge X :=
  (fun x y ↦ (q + q') x * diff r x y) + (fun x y ↦ diff q' x y * (r + r') y)

theorem curl_delta (q r q' r' : X → F) (a b c d : X) :
    curl (delta q r q' r') a b c d =
      cup (diff q) (diff r) a b c d + cup (diff q') (diff r') a b c d := by
  have h := cup_diff_left (q + q') (diff r) a b c d
  have k := cup_diff_right (diff q') (r + r') a b c d
  rw [curl_diff, mul_zero, add_zero, diff_add, cup_add_left] at h
  rw [curl_diff, zero_mul, add_zero, diff_add, cup_add_right] at k
  rw [delta, curl_add, ← h, ← k, sum_pairs]

/-- A sign which does not change over a little cube. -/
def Same (p p' : X → F) (a b c d : X) :=
  ∃ u, p a = u ∧ p b = u ∧ p c = u ∧ p d = u ∧
    p' a = u ∧ p' b = u ∧ p' c = u ∧ p' d = u

/-- Change of a triple of signs on a square. -/
theorem change_cell {p q r p' q' r' : X → F} {a b c d : X}
    (h : Same p p' a b c d ∨ Same q q' a b c d ∨ Same r r' a b c d) :
    index p q r a b c d + index p' q' r' a b c d =
      curl (fun x y ↦ p x * delta q r q' r' x y) a b c d := by
  rcases h with h | h | h
  · obtain ⟨u, ha, hb, hc, -, ha', -⟩ := h
    rw [index, index, ha, ha', ← mul_add, ← curl_delta]
    simp only [curl, ha, hb, hc, mul_add]
  · obtain ⟨_, h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩ := h
    simp only [curl, index, cup, delta, Pi.add_apply, diff, h₁, h₂, h₃, h₅, h₆, h₇, h₈,
      twice, mul_zero, zero_mul, add_zero]
  obtain ⟨_, h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩ := h
  simp only [curl, index, cup, delta, Pi.add_apply, diff, h₁, h₂, h₃, h₄, h₆, h₇, h₈,
    twice, mul_zero, add_zero]

theorem change_grid {n : ℕ} {g : Pair X} (hm : Matched n g) {p q r p' q' r' : X → F}
    (h : ∀ s, ∀ i < n, ∀ j < n, let a := g s i j; let b := g s (i + 1) j
      let c := g s i (j + 1); let d := g s (i + 1) (j + 1)
      Same p p' a b c d ∨ Same q q' a b c d ∨ Same r r' a b c d) :
    both n g (index p q r) = both n g (index p' q' r') := by
  have hz : both n g (index p q r) + both n g (index p' q' r') = 0 := by
    rw [← both_add, ← both_curl hm (fun x y ↦ p x * delta q r q' r' x y)]
    exact both_congr fun s i hi j hj ↦ change_cell (h s i hi j hj)
  exact (cancel_right _ (both n g (index p' q' r'))).symm.trans
    (by rw [hz, zero_add])

end Grid

end

end TopologyByExample.Minc
