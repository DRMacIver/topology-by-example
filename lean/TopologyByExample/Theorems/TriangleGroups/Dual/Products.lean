/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Boundary
public import Mathlib.LinearAlgebra.BilinearMap

/-!
# Chains of products of triangle tilings

In each degree split the basis according to the dimensions of the
two factors. Bilinear maps on chains extend uniquely from pairs of
basis elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Product

/-- A bilinear operation on chains. -/
abbrev Bi (S T U : Type) := Ch S →ₗ[ℤ] Ch T →ₗ[ℤ] Ch U

variable {S T U A B : Type}

/-- Apply a linear map to the first factor. -/
def left (f : Ch A →ₗ[ℤ] Ch S) (b : Bi S T U) : Bi A T U := b.comp f

/-- Apply a linear map to the second factor. -/
def right (f : Ch A →ₗ[ℤ] Ch T) (b : Bi S T U) : Bi S A U := (b.flip.comp f).flip

@[simp] theorem left_apply (f : Ch A →ₗ[ℤ] Ch S) (b : Bi S T U) (x : Ch A) (y : Ch T) :
    left f b x y = b (f x) y := rfl

@[simp] theorem right_apply (f : Ch A →ₗ[ℤ] Ch T) (b : Bi S T U) (x : Ch S) (y : Ch A) :
    right f b x y = b x (f y) := rfl

/-- Pair the basis elements in one part of the chain group. -/
def box (i : S → T → A) : Bi S T A := bil fun s t ↦ atom (i s t)

@[simp] theorem box_atom (i : S → T → A) (s : S) (t : T) :
    box i (atom s) (atom t) = atom (i s t) := bil_atom _ _ _

theorem box_apply (i : S → T → A) (f : Ch A →ₗ[ℤ] Ch B) (b : Bi S T B)
    (h : ∀ s t, f (atom (i s t)) = b (atom s) (atom t)) (x : Ch S) (y : Ch T) :
    f (box i x y) = b x y := by
  let L : (Ch A →ₗ[ℤ] Ch B) →ₗ[ℤ] (Ch T →ₗ[ℤ] Ch A) →ₗ[ℤ] (Ch T →ₗ[ℤ] Ch B) :=
    LinearMap.llcomp ℤ _ _ _
  have eq : (L f).comp (box i) = b := by
    apply on_pairs
    intro s t
    change f (box i (atom s) (atom t)) = _
    rw [box_atom]
    exact h s t
  exact congrArg (fun g : Bi S T B ↦ g x y) eq

variable (t u : Signature)

/-- Product cells in dimension zero. -/
abbrev C₀ := Vertex t × Vertex u

/-- Product cells in dimension one. -/
abbrev C₁ := Edge t × Vertex u ⊕ Vertex t × Edge u

/-- Product cells in dimension two. -/
abbrev C₂ := t.W × Vertex u ⊕ Edge t × Edge u ⊕ Vertex t × u.W

/-- Product cells in dimension three. -/
abbrev C₃ := t.W × Edge u ⊕ Edge t × u.W

/-- Product cells in dimension four. -/
abbrev C₄ := t.W × u.W

/-- Pair two vertices. -/
def p00 : Bi (Vertex t) (Vertex u) (C₀ t u) := box Prod.mk

/-- Pair an edge with a vertex. -/
def p10 : Bi (Edge t) (Vertex u) (C₁ t u) := box fun a b ↦ Sum.inl (a, b)

/-- Pair a vertex with an edge. -/
def p01 : Bi (Vertex t) (Edge u) (C₁ t u) := box fun a b ↦ Sum.inr (a, b)

/-- Pair a chamber with a vertex. -/
def p20 : Bi t.W (Vertex u) (C₂ t u) := box fun a b ↦ Sum.inl (a, b)

/-- Pair two edges. -/
def p11 : Bi (Edge t) (Edge u) (C₂ t u) := box fun a b ↦ Sum.inr (Sum.inl (a, b))

/-- Pair a vertex with a chamber. -/
def p02 : Bi (Vertex t) u.W (C₂ t u) := box fun a b ↦ Sum.inr (Sum.inr (a, b))

/-- Pair a chamber with an edge. -/
def p21 : Bi t.W (Edge u) (C₃ t u) := box fun a b ↦ Sum.inl (a, b)

/-- Pair an edge with a chamber. -/
def p12 : Bi (Edge t) u.W (C₃ t u) := box fun a b ↦ Sum.inr (a, b)

/-- Pair two chambers. -/
def p22 : Bi t.W u.W (C₄ t u) := box Prod.mk

end TopologyByExample.TriangleGroups.Dual.Product
