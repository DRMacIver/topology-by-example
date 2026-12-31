/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Resolution
public import TopologyByExample.Theorems.TriangleGroups.Dual.Products

/-!
# Adjoining one triangle complex to a resolution

Shift the input by two degrees to combine all formulas for the
three summands of the product without exceptional low indices.
The sign on the input differential depends on the triangle degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Extension

open OrbitLefschetz Product

variable {G : Type} [Group G] (R : Resolution G) (t : Signature)

/-- Bases of a resolution, preceded by two empty sets. -/
abbrev H : ℕ → Type
  | 0 => Empty
  | 1 => Empty
  | n + 2 => R.B n

/-- Differential after shifting the input. -/
def horizontal : ∀ n, Ch (H R (n + 1)) →ₗ[ℤ] Ch (H R n)
  | 0 => 0
  | 1 => 0
  | n + 2 => R.d n

theorem horizontal_squared (n) (z) :
    horizontal R n (horizontal R (n + 1) z) = 0 := by
  match n with
  | 0 => rfl
  | 1 => rfl
  | k + 2 => exact R.dd k z

/-- Basis of the total complex. -/
abbrev B (n : ℕ) :=
  H R (n + 2) × Vertex t ⊕ H R (n + 1) × Edge t ⊕ H R n × t.W

/-- Pair the input with a vertex. -/
def v (n) : Bi (H R (n + 2)) (Vertex t) (B R t n) :=
  box fun a b ↦ .inl (a, b)

/-- Pair the input with an edge. -/
def e (n) : Bi (H R (n + 1)) (Edge t) (B R t n) :=
  box fun a b ↦ .inr (.inl (a, b))

/-- Pair the input with a chamber. -/
def c (n) : Bi (H R n) t.W (B R t n) :=
  box fun a b ↦ .inr (.inr (a, b))

/-- Differential with the sign on the horizontal part. -/
def d (n) : Ch (B R t (n + 1)) →ₗ[ℤ] Ch (B R t n) :=
  lin fun
  | .inl (a, b) => v R t n (horizontal R (n + 2) (atom a)) (atom b)
  | .inr (.inl (a, b)) =>
      v R t n (atom a) (d₁ t (atom b)) - e R t n (horizontal R (n + 1) (atom a)) (atom b)
  | .inr (.inr (a, b)) =>
      e R t n (atom a) (d₂ t (atom b)) + c R t n (horizontal R n (atom a)) (atom b)

theorem d_v (n x y) :
    d R t n (v R t (n + 1) x y) = v R t n (horizontal R (n + 2) x) y :=
  box_apply _ _ (left (horizontal R (n + 2)) (v R t n)) (fun _ _ ↦ lin_atom _ _) x y

theorem d_e (n x y) :
    d R t n (e R t (n + 1) x y) =
      v R t n x (d₁ t y) - e R t n (horizontal R (n + 1) x) y :=
  box_apply _ _ (right (d₁ t) (v R t n) - left (horizontal R (n + 1)) (e R t n))
    (fun _ _ ↦ lin_atom _ _) x y

theorem d_c (n x y) :
    d R t n (c R t (n + 1) x y) = e R t n x (d₂ t y) + c R t n (horizontal R n x) y :=
  box_apply _ _ (right (d₂ t) (e R t n) + left (horizontal R n) (c R t n))
    (fun _ _ ↦ lin_atom _ _) x y

theorem ext {A : Type} [AddCommGroup A] {n}
    {f g : Ch (B R t n) →ₗ[ℤ] A}
    (h₀ : ∀ x y, f (v R t n x y) = g (v R t n x y))
    (h₁ : ∀ x y, f (e R t n x y) = g (e R t n x y))
    (h₂ : ∀ x y, f (c R t n x y) = g (c R t n x y)) : f = g := by
  apply on_atoms
  rintro (⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩)
  · simpa only [v, box_atom] using h₀ (atom a) (atom b)
  · simpa only [e, box_atom] using h₁ (atom a) (atom b)
  · simpa only [c, box_atom] using h₂ (atom a) (atom b)

theorem dd (n z) : d R t n (d R t (n + 1) z) = 0 := by
  suffices (d R t n).comp (d R t (n + 1)) = 0 from DFunLike.congr_fun this z
  apply ext R t
  · intro x y
    rw [LinearMap.comp_apply, d_v, d_v, horizontal_squared, map_zero,
      LinearMap.zero_apply, LinearMap.zero_apply]
  · intro x y
    rw [LinearMap.comp_apply, d_e, map_sub, d_v, d_e, horizontal_squared,
      map_zero, LinearMap.zero_apply, LinearMap.zero_apply, sub_zero, sub_self]
  intro x y
  rw [LinearMap.comp_apply, d_c, map_add, d_e, d_c, horizontal_squared, d₁_d₂,
    map_zero, map_zero, LinearMap.zero_apply, LinearMap.zero_apply]
  abel

end TopologyByExample.TriangleGroups.Dual.Extension
