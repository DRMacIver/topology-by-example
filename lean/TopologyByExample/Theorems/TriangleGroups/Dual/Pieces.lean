/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Products

/-!
# Linear maps on the summands of product chains

Each choice of bilinear operations on the allowed pairs of dimensions
defines a linear map on the corresponding total degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Product

variable {t u : Signature} {S : Type}

/-- Extend an operation on pairs of vertices. -/
def map₀ (a : Bi (Vertex t) (Vertex u) S) : Ch (C₀ t u) →ₗ[ℤ] Ch S :=
  lin fun z ↦ a (atom z.1) (atom z.2)

/-- Extend operations on pairs of total dimension one. -/
def map₁ (a : Bi (Edge t) (Vertex u) S) (b : Bi (Vertex t) (Edge u) S) :
    Ch (C₁ t u) →ₗ[ℤ] Ch S :=
  lin <| Sum.elim (fun z ↦ a (atom z.1) (atom z.2)) (fun z ↦ b (atom z.1) (atom z.2))

/-- Extend operations on pairs of total dimension two. -/
def map₂ (a : Bi t.W (Vertex u) S) (b : Bi (Edge t) (Edge u) S) (c : Bi (Vertex t) u.W S) :
    Ch (C₂ t u) →ₗ[ℤ] Ch S :=
  lin <| Sum.elim (fun z ↦ a (atom z.1) (atom z.2))
    (Sum.elim (fun z ↦ b (atom z.1) (atom z.2)) (fun z ↦ c (atom z.1) (atom z.2)))

/-- Extend operations on pairs of total dimension three. -/
def map₃ (a : Bi t.W (Edge u) S) (b : Bi (Edge t) u.W S) : Ch (C₃ t u) →ₗ[ℤ] Ch S :=
  lin <| Sum.elim (fun z ↦ a (atom z.1) (atom z.2)) (fun z ↦ b (atom z.1) (atom z.2))

/-- Extend an operation on pairs of chambers. -/
def map₄ (a : Bi t.W u.W S) : Ch (C₄ t u) →ₗ[ℤ] Ch S :=
  lin fun z ↦ a (atom z.1) (atom z.2)

@[simp] theorem map₀_p00 (a : Bi (Vertex t) (Vertex u) S) (x y) :
    map₀ a (p00 t u x y) = a x y :=
  box_apply Prod.mk _ a (fun _ _ ↦ lin_atom _ _) x y

@[simp] theorem map₁_p10 (a : Bi (Edge t) (Vertex u) S) (b : Bi (Vertex t) (Edge u) S) (x y) :
    map₁ a b (p10 t u x y) = a x y :=
  box_apply (fun x y ↦ Sum.inl (x, y)) _ a (fun _ _ ↦ lin_atom _ _) x y

@[simp] theorem map₁_p01 (a : Bi (Edge t) (Vertex u) S) (b : Bi (Vertex t) (Edge u) S) (x y) :
    map₁ a b (p01 t u x y) = b x y :=
  box_apply (fun x y ↦ Sum.inr (x, y)) _ b (fun _ _ ↦ lin_atom _ _) x y

@[simp] theorem map₂_p20 (a : Bi t.W (Vertex u) S) (b : Bi (Edge t) (Edge u) S)
    (c : Bi (Vertex t) u.W S) (x y) : map₂ a b c (p20 t u x y) = a x y :=
  box_apply (fun x y ↦ Sum.inl (x, y)) _ a (fun _ _ ↦ lin_atom _ _) x y

@[simp] theorem map₂_p11 (a : Bi t.W (Vertex u) S) (b : Bi (Edge t) (Edge u) S)
    (c : Bi (Vertex t) u.W S) (x y) : map₂ a b c (p11 t u x y) = b x y :=
  box_apply (fun x y ↦ Sum.inr (Sum.inl (x, y))) _ b (fun _ _ ↦ lin_atom _ _) x y

@[simp] theorem map₂_p02 (a : Bi t.W (Vertex u) S) (b : Bi (Edge t) (Edge u) S)
    (c : Bi (Vertex t) u.W S) (x y) : map₂ a b c (p02 t u x y) = c x y :=
  box_apply (fun x y ↦ Sum.inr (Sum.inr (x, y))) _ c (fun _ _ ↦ lin_atom _ _) x y

@[simp] theorem map₃_p21 (a : Bi t.W (Edge u) S) (b : Bi (Edge t) u.W S) (x y) :
    map₃ a b (p21 t u x y) = a x y :=
  box_apply (fun x y ↦ Sum.inl (x, y)) _ a (fun _ _ ↦ lin_atom _ _) x y

@[simp] theorem map₃_p12 (a : Bi t.W (Edge u) S) (b : Bi (Edge t) u.W S) (x y) :
    map₃ a b (p12 t u x y) = b x y :=
  box_apply (fun x y ↦ Sum.inr (x, y)) _ b (fun _ _ ↦ lin_atom _ _) x y

@[simp] theorem map₄_p22 (a : Bi t.W u.W S) (x y) :
    map₄ a (p22 t u x y) = a x y :=
  box_apply Prod.mk _ a (fun _ _ ↦ lin_atom _ _) x y

end TopologyByExample.TriangleGroups.Dual.Product
