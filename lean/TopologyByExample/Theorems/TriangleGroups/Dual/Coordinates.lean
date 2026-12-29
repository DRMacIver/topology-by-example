/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Products

/-!
# Coordinates of product chains

A coefficient in the indicated summand is the product of the two
coefficients. Other summands contribute zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Product

variable {S T A : Type}

private theorem box_at (i : S → T → A) (v : A) (s : S) (t : T)
    (h : ∀ a b, i a b = v ↔ a = s ∧ b = t) (x y) :
    box i x y v = x s * y t := by
  classical
  induction x using chain_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb, add_mul]
  | term a k =>
    induction y using chain_induction with
    | zero => simp
    | add y z hy hz =>
      rw [map_add, Finsupp.add_apply, hy, hz, Finsupp.add_apply, mul_add]
    | term b l =>
      simp only [map_smul, LinearMap.smul_apply, box_atom, Finsupp.smul_apply, smul_eq_mul,
        atom_apply, h]
      by_cases ha : a = s <;> by_cases hb : b = t <;> simp [ha, hb, mul_comm]

private theorem box_off (i : S → T → A) (v : A) (h : ∀ a b, i a b ≠ v) (x y) :
    box i x y v = 0 := by
  induction x using chain_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | term a k =>
    induction y using chain_induction with
    | zero => simp
    | add y z hy hz => rw [map_add, Finsupp.add_apply, hy, hz, add_zero]
    | term b l =>
      have e : atom (i a b) v = 0 := Finsupp.single_eq_of_ne (h a b).symm
      simp [e]

variable {t u : Signature}

/-- The basis cells of bidegree (2,0). -/
def i20 (x : t.W) (y : Vertex u) : C₂ t u := Sum.inl (x, y)

/-- The basis cells of bidegree (1,1). -/
def i11 (x : Edge t) (y : Edge u) : C₂ t u := Sum.inr (Sum.inl (x, y))

/-- The basis cells of bidegree (0,2). -/
def i02 (x : Vertex t) (y : u.W) : C₂ t u := Sum.inr (Sum.inr (x, y))

/-- The basis cells of bidegree (2,1). -/
def i21 (x : t.W) (y : Edge u) : C₃ t u := Sum.inl (x, y)

/-- The basis cells of bidegree (1,2). -/
def i12 (x : Edge t) (y : u.W) : C₃ t u := Sum.inr (x, y)

@[simp] theorem p20_i20 (x y a b) : p20 t u x y (i20 a b) = x a * y b :=
  box_at i20 _ a b (by simp [i20]) x y

@[simp] theorem p20_i11 (x y a b) : p20 t u x y (i11 a b) = 0 :=
  box_off i20 _ (by simp [i20, i11]) x y

@[simp] theorem p20_i02 (x y a b) : p20 t u x y (i02 a b) = 0 :=
  box_off i20 _ (by simp [i20, i02]) x y

@[simp] theorem p11_i20 (x y a b) : p11 t u x y (i20 a b) = 0 :=
  box_off i11 _ (by simp [i11, i20]) x y

@[simp] theorem p11_i11 (x y a b) : p11 t u x y (i11 a b) = x a * y b :=
  box_at i11 _ a b (by simp [i11]) x y

@[simp] theorem p11_i02 (x y a b) : p11 t u x y (i02 a b) = 0 :=
  box_off i11 _ (by simp [i11, i02]) x y

@[simp] theorem p02_i20 (x y a b) : p02 t u x y (i20 a b) = 0 :=
  box_off i02 _ (by simp [i02, i20]) x y

@[simp] theorem p02_i11 (x y a b) : p02 t u x y (i11 a b) = 0 :=
  box_off i02 _ (by simp [i02, i11]) x y

@[simp] theorem p02_i02 (x y a b) : p02 t u x y (i02 a b) = x a * y b :=
  box_at i02 _ a b (by simp [i02]) x y

@[simp] theorem p21_i21 (x y a b) : p21 t u x y (i21 a b) = x a * y b :=
  box_at i21 _ a b (by simp [i21]) x y

@[simp] theorem p21_i12 (x y a b) : p21 t u x y (i12 a b) = 0 :=
  box_off i21 _ (by simp [i21, i12]) x y

@[simp] theorem p12_i21 (x y a b) : p12 t u x y (i21 a b) = 0 :=
  box_off i12 _ (by simp [i12, i21]) x y

@[simp] theorem p12_i12 (x y a b) : p12 t u x y (i12 a b) = x a * y b :=
  box_at i12 _ a b (by simp [i12]) x y

@[simp] theorem p22_apply (x y a b) : p22 t u x y (a, b) = x a * y b :=
  box_at Prod.mk _ a b (by simp) x y

end TopologyByExample.TriangleGroups.Dual.Product
