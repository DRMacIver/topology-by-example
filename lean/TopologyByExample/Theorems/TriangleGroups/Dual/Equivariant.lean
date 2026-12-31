/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Action

/-!
# Equivariance of the product differential

The action preserves the bigrading and translates each factor on
every product of basis elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Product

private theorem push_box {S T A : Type} (i : S → T → A) (g : S → S) (h : T → T)
    (k : A → A) (he : ∀ s t, k (i s t) = i (g s) (h t)) (x y) :
    push k (box i x y) = box i (push g x) (push h y) := by
  refine box_apply i _ (left (push g) (right (push h) (box i))) ?_ x y
  intro s t
  rw [left_apply, right_apply, push_atom, push_atom, push_atom, box_atom, he]

variable {t u : Signature} (d : t.D) (e : u.D)

/-- Translation on pairs of vertices. -/
def L₀ : Ch (C₀ t u) →ₗ[ℤ] Ch (C₀ t u) := push (move d e 0)

/-- Translation in degree one. -/
def L₁ : Ch (C₁ t u) →ₗ[ℤ] Ch (C₁ t u) := push (move d e 1)

/-- Translation in degree two. -/
def L₂ : Ch (C₂ t u) →ₗ[ℤ] Ch (C₂ t u) := push (move d e 2)

/-- Translation in degree three. -/
def L₃ : Ch (C₃ t u) →ₗ[ℤ] Ch (C₃ t u) := push (move d e 3)

/-- Translation on pairs of chambers. -/
def L₄ : Ch (C₄ t u) →ₗ[ℤ] Ch (C₄ t u) := push (move d e 4)

@[simp] theorem L₀_p00 (x y) :
    L₀ d e (p00 t u x y) = p00 t u (push (tr₀ d) x) (push (tr₀ e) y) :=
  push_box Prod.mk _ _ (move d e 0) (fun _ _ ↦ rfl) x y

@[simp] theorem L₁_p10 (x y) :
    L₁ d e (p10 t u x y) = p10 t u (push (tr₁ d) x) (push (tr₀ e) y) :=
  push_box (fun x y ↦ Sum.inl (x, y)) _ _ (move d e 1) (fun _ _ ↦ rfl) x y

@[simp] theorem L₁_p01 (x y) :
    L₁ d e (p01 t u x y) = p01 t u (push (tr₀ d) x) (push (tr₁ e) y) :=
  push_box (fun x y ↦ Sum.inr (x, y)) _ _ (move d e 1) (fun _ _ ↦ rfl) x y

@[simp] theorem L₂_p20 (x y) :
    L₂ d e (p20 t u x y) = p20 t u (push (tr₂ d) x) (push (tr₀ e) y) :=
  push_box (fun x y ↦ Sum.inl (x, y)) _ _ (move d e 2) (fun _ _ ↦ rfl) x y

@[simp] theorem L₂_p11 (x y) :
    L₂ d e (p11 t u x y) = p11 t u (push (tr₁ d) x) (push (tr₁ e) y) :=
  push_box (fun x y ↦ Sum.inr (Sum.inl (x, y))) _ _ (move d e 2) (fun _ _ ↦ rfl) x y

@[simp] theorem L₂_p02 (x y) :
    L₂ d e (p02 t u x y) = p02 t u (push (tr₀ d) x) (push (tr₂ e) y) :=
  push_box (fun x y ↦ Sum.inr (Sum.inr (x, y))) _ _ (move d e 2) (fun _ _ ↦ rfl) x y

@[simp] theorem L₃_p21 (x y) :
    L₃ d e (p21 t u x y) = p21 t u (push (tr₂ d) x) (push (tr₁ e) y) :=
  push_box (fun x y ↦ Sum.inl (x, y)) _ _ (move d e 3) (fun _ _ ↦ rfl) x y

@[simp] theorem L₃_p12 (x y) :
    L₃ d e (p12 t u x y) = p12 t u (push (tr₁ d) x) (push (tr₂ e) y) :=
  push_box (fun x y ↦ Sum.inr (x, y)) _ _ (move d e 3) (fun _ _ ↦ rfl) x y

@[simp] theorem L₄_p22 (x y) :
    L₄ d e (p22 t u x y) = p22 t u (push (tr₂ d) x) (push (tr₂ e) y) :=
  push_box Prod.mk _ _ (move d e 4) (fun _ _ ↦ rfl) x y

theorem D₁_L₁ : (D₁ t u).comp (L₁ d e) = (L₀ d e).comp (D₁ t u) := by
  apply ext₁ <;> intro x y <;> simp [D₁, tr_d₁]

theorem D₂_L₂ : (D₂ t u).comp (L₂ d e) = (L₁ d e).comp (D₂ t u) := by
  apply ext₂ <;> intro x y <;> simp [D₂, tr_d₁, tr_d₂]

theorem D₃_L₃ : (D₃ t u).comp (L₃ d e) = (L₂ d e).comp (D₃ t u) := by
  apply ext₃ <;> intro x y <;> simp [D₃, tr_d₁, tr_d₂]

theorem D₄_L₄ : (D₄ t u).comp (L₄ d e) = (L₃ d e).comp (D₄ t u) := by
  apply ext₄
  intro x y
  simp [D₄, tr_d₂]

theorem equivariant (n) (z) :
    boundary t u n (push (move d e (n + 1)) z) =
      push (move d e n) (boundary t u n z) := by
  match n with
  | 0 => exact DFunLike.congr_fun (D₁_L₁ d e) z
  | 1 => exact DFunLike.congr_fun (D₂_L₂ d e) z
  | 2 => exact DFunLike.congr_fun (D₃_L₃ d e) z
  | 3 => exact DFunLike.congr_fun (D₄_L₄ d e) z
  | _ + 4 => exact (map_zero _).symm

end TopologyByExample.TriangleGroups.Dual.Product
