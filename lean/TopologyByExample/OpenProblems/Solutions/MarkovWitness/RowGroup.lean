/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic.Abel
public import Mathlib.Data.Fintype.EquivFin

/-!
# A group built from a grid of involutions

The first coordinate is a finitely supported vector on a countable grid. The second
assigns a finitely supported function to each row, with no bound on the number of rows
used. The final coordinate lies in the field with two elements. A bilinear form
defines the multiplication and makes two distinct basis elements in the same row
fail to commute by a fixed central element.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness

noncomputable section

/-- The central coordinate field. -/
abbrev K := ZMod 2
/-- The countable grid indexing the involutions. -/
abbrev I := ℕ × ℕ
/-- Finitely supported vectors on the grid. -/
abbrev V := I →₀ K
/-- Row functions with finite support in each row. -/
abbrev T := ℕ → (ℕ →₀ K)
/-- The additive base of the central extension. -/
abbrev P := V × T

/-- A strictly upper triangular form in each row of the grid. -/
def triangular (i j : I) : K := if i.1 = j.1 ∧ i.2 < j.2 then 1 else 0

/-- The linear functional on grid vectors associated with a base point. -/
def kernel (p : P) : I → K :=
  Finsupp.linearCombination K triangular p.1 + fun i => p.2 i.1 i.2

/-- The bilinear term in the central coordinate of the group law. -/
def coc (p q : P) : K := Finsupp.bilinearCombination K K (kernel p) q.1

@[simp] theorem kernel_zero : kernel 0 = 0 := by ext; simp [kernel]
@[simp] theorem kernel_add (p q : P) : kernel (p + q) = kernel p + kernel q := by
  ext; simp [kernel]; abel

@[simp] theorem coc_zero_left (p : P) : coc 0 p = 0 := by simp [coc]
@[simp] theorem coc_zero_right (p : P) : coc p 0 = 0 := by simp [coc]
@[simp] theorem coc_add_left (p q r : P) : coc (p + q) r = coc p r + coc q r := by
  unfold coc
  rw [kernel_add, map_add]; rfl
@[simp] theorem coc_add_right (p q r : P) : coc p (q + r) = coc p q + coc p r := by
  simp [coc]
@[simp] theorem coc_neg_left (p q : P) : coc (-p) q = -coc p q := by
  apply eq_neg_of_add_eq_zero_left
  rw [← coc_add_left, neg_add_cancel, coc_zero_left]

/-- The group carrier with its additive base and central coordinate. -/
@[ext] structure G where
  /-- The grid vector and the family of row functions. -/
  p : P
  /-- The central coordinate in the two-element field. -/
  z : K

/-- Multiplication twisted by the bilinear form. -/
def op (a b : G) : G := ⟨a.p + b.p, a.z + b.z + coc a.p b.p⟩
/-- The group identity. -/
def idG : G := ⟨0, 0⟩
/-- The group inverse. -/
def rev (a : G) : G := ⟨-a.p, -a.z + coc a.p a.p⟩

instance : Group G where
  mul := op
  one := idG
  inv := rev
  mul_assoc a b c := by
    change op (op a b) c = op a (op b c)
    apply G.ext <;> simp only [op, coc_add_left, coc_add_right] <;> abel
  one_mul a := by change op idG a = a; apply G.ext <;> simp [op, idG]
  mul_one a := by change op a idG = a; apply G.ext <;> simp [op, idG]
  inv_mul_cancel a := by
    change op (rev a) a = idG
    apply G.ext <;> simp only [op, rev, idG, coc_neg_left] <;> abel

@[simp] theorem mul_p (a b : G) : (a * b).p = a.p + b.p := rfl
@[simp] theorem mul_z (a b : G) : (a * b).z = a.z + b.z + coc a.p b.p := rfl
@[simp] theorem one_p : (1 : G).p = 0 := rfl
@[simp] theorem one_z : (1 : G).z = 0 := rfl

/-- The involution at a grid point. -/
def a (i : I) : G := ⟨(Finsupp.single i 1, 0), 0⟩
/-- The nonidentity central element with zero base coordinates. -/
def marker : G := ⟨0, 1⟩
/-- The group element encoding the chosen row functions. -/
def tester (t : T) : G := ⟨(0, t), 0⟩
/-- The set of grid involutions. -/
def A : Set G := Set.range a

theorem marker_ne : marker ≠ 1 := by
  intro h
  exact one_ne_zero (congrArg G.z h)

@[simp] theorem coc_a (i j : I) : coc (a i).p (a j).p = triangular i j := by
  simp [coc, kernel, a]

theorem a_invol (i : I) : a i * a i = 1 := by
  apply G.ext
  · apply Prod.ext
    · change Finsupp.single i (1 : K) + Finsupp.single i 1 = 0
      rw [← Finsupp.single_add, show (1 : K)+1 = 0 by decide, Finsupp.single_zero]
    · simp [a]
  · simp [triangular, a, coc, kernel]

theorem one_not_mem : 1 ∉ A := by
  rintro ⟨i, h⟩
  have e := congrArg (fun (x : G) => x.p.1 i) h
  simp [a] at e

theorem row_pair {n i j : ℕ} (h : i < j) :
    a (n, i) * a (n, j) = marker * (a (n, j) * a (n, i)) := by
  apply G.ext
  · simp [marker, add_comm]
  · simp [marker, triangular, h, Nat.not_lt_of_ge h.le, a, coc, kernel]

theorem tester_pair (t : T) (x : G) :
    tester t * x = marker * (x * tester t) ↔
      Finsupp.linearCombination K (fun i : I => t i.1 i.2) x.p.1 = 1 := by
  constructor
  · intro h
    have hz := congrArg G.z h
    simp [tester, marker, coc, kernel, show (fun _ : I => (0:K)) = 0 from rfl] at hz
    simpa [add_comm] using hz
  · intro h
    apply G.ext
    · simp [tester, marker, add_comm]
    · simp [tester, marker, coc, kernel, h, add_comm, show (fun _ : I => (0:K)) = 0 from rfl]
end
end TopologyByExample.OpenProblems.Solutions.MarkovWitness
