/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Diagonal
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Horizontal

/-!
# Shifting the horizontal chains

Prepend two zero modules to index the three vertical degrees
uniformly. The shifted horizontal maps still commute with every
equivariant change of coefficients and preserve saturation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz Extension

variable {G D A B C : Type} [Group G] [Group D] [AddCommGroup A] [AddCommGroup B]
  [AddCommGroup C] (R : Resolution G) (r : G →* D)

/-- Orbit chains after the shift. -/
abbrev Level (n) (A : Type) := Orb G (H R n) A

/-- The shifted horizontal differential. -/
abbrev along (a : Rep D A) (n) : Level R (n + 1) A →ₗ[ℤ] Level R n A :=
  transfer (a.comp r) (horizontal R n)

/-- Pointwise change of coefficients. -/
abbrev across (n) (f : A →ₗ[ℤ] B) : Level R n A →ₗ[ℤ] Level R n B :=
  vertical G (H R n) f

theorem shift_compatible (n) : Compatible G (horizontal R n) := horizontal_equiv R n

theorem shift_saturated (a : Rep D A) (h : ∀ j, Saturated (differential R (a.comp r) j)) (n) :
    Saturated (along R r a n) := by
  match n with
  | 0 =>
    intro _ _ x _ _
    exact ⟨0, funext fun i ↦ Empty.elim i.out⟩
  | 1 =>
    intro _ _ x _ _
    exact ⟨0, funext fun i ↦ Empty.elim i.out⟩
  | n + 2 => exact h n

theorem across_comp (n) {f : A →ₗ[ℤ] B} {g : B →ₗ[ℤ] C} {j : A →ₗ[ℤ] C}
    (h : ∀ x, g (f x) = j x) (z : Level R n A) :
    across R n g (across R n f z) = across R n j z := funext fun i ↦ h (z i)

theorem across_multiple (n) {f : A →ₗ[ℤ] B} {g : B →ₗ[ℤ] C} {j : A →ₗ[ℤ] C} {m : ℤ}
    (h : ∀ x, g (f x) = m • j x) (z : Level R n A) :
    across R n g (across R n f z) = m • across R n j z := funext fun i ↦ h (z i)

variable [∀ n, Finite (Orbits G (H R n))]

theorem along_squared (a : Rep D A) (n) (x) :
    along R r a n (along R r a (n + 1) x) = 0 := by
  suffices (along R r a n).comp (along R r a (n + 1)) = 0 from DFunLike.congr_fun this x
  apply ext_single (a.comp r)
  intro s v
  unfold along
  rw [LinearMap.comp_apply, (shift_compatible R _).transfer_single,
    (shift_compatible R _).transfer_put, horizontal_squared, put_zero, LinearMap.zero_apply]

theorem interchange (n) {a : Rep D A} {b : Rep D B} {f : A →ₗ[ℤ] B}
    (h : Equivariant a b f) (x) :
    across R n f (along R r a n x) = along R r b n (across R (n + 1) f x) :=
  (shift_compatible R _).commute (a := a.comp r) (b := b.comp r) (fun g ↦ h (r g)) x

end TopologyByExample.TriangleGroups.Dual.Twisted
