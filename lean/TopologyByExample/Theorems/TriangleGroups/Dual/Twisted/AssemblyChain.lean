/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Assembly

/-!
# Boundary compatibility for the component map

The horizontal terms transfer the product differential. The two
vertical terms apply the surface maps on coefficients, with the
middle horizontal term carrying the minus sign.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz Dual.Extension

attribute [local instance] vertexAction edgeAction

variable {G : Type} [Group G] {t : Signature} (R : Resolution G) (r : G →* t.D)
  (L : Surface t)

theorem border_addV (n x) : border R r L n (addV R L (n + 1) x) =
    addV R L n (along R r L.a₀ (n + 2) x) := by
  simp [border, addV]

theorem border_addE (n x) : border R r L n (addE R L (n + 1) x) =
    addV R L n (across R (n + 2) L.ends x) - addE R L n (along R r L.a₁ (n + 1) x) := by
  simp [border, addV, addE]

theorem border_addC (n x) : border R r L n (addC R L (n + 1) x) =
    addE R L n (across R (n + 1) L.sides x) + addC R L n (along R r L.a₂ n x) := by
  simp [border, addE, addC]

theorem across_put {A B : Type} [AddCommGroup A] [AddCommGroup B] {a : Rep t.D A}
    {b : Rep t.D B} {f : A →ₗ[ℤ] B} (h : Equivariant a b f) (n x y) :
    across R n f (put (a.comp r) x y) = put (b.comp r) x (f y) :=
  Equivariant.vertical_put (a := a.comp r) (b := b.comp r) (fun g ↦ h (r g)) x y

variable [∀ n, Finite (Orbits G (H R n))]

theorem along_put {A : Type} [AddCommGroup A] (a : Rep t.D A) (n x y) :
    along R r a n (put (a.comp r) x y) = put (a.comp r) (horizontal R n x) y :=
  (shift_compatible R _).transfer_put _ _ _

theorem assemble_boundary (n z) :
    assemble R r L n (d R t n z) = border R r L n (assemble R r L (n + 1) z) := by
  suffices (assemble R r L n).comp (d R t n) =
      (border R r L n).comp (assemble R r L (n + 1)) from DFunLike.congr_fun this z
  apply Dual.Extension.ext R t
  · intro x y
    rw [LinearMap.comp_apply, LinearMap.comp_apply, d_v, assemble_v, assemble_v,
      border_addV, along_put]
  · intro x y
    rw [LinearMap.comp_apply, LinearMap.comp_apply, d_e, map_sub, assemble_v, assemble_e,
      assemble_e, border_addE, along_put, across_put R r L.ends_equivariant, L.ends_proj]
  intro x y
  rw [LinearMap.comp_apply, LinearMap.comp_apply, d_c, map_add, assemble_e, assemble_c,
    assemble_c, border_addC, along_put, across_put R r L.sides_equivariant, L.sides_proj]

end TopologyByExample.TriangleGroups.Dual.Twisted
