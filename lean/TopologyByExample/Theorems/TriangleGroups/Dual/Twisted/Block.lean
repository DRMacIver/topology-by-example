/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Levels
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Vertical

/-!
# The three components of a total chain

Use the orbit chains of the surface as the three coefficient
modules. The horizontal differential takes a minus sign in
surface degree one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz Dual.Extension

variable {G : Type} [Group G] {t : Signature} (R : Resolution G) (r : G →* t.D)
  (L : Surface t)

/-- A chain in total degree n in the orbit complex. -/
abbrev Block (n) := Level R (n + 2) L.F₀ × Level R (n + 1) L.F₁ × Level R n L.F₂

/-- Total boundary in components. -/
def border (n) : Block R L (n + 1) →ₗ[ℤ] Block R L n where
  toFun y :=
    (along R r L.a₀ (n + 2) y.1 + across R (n + 2) L.ends y.2.1,
      across R (n + 1) L.sides y.2.2 - along R r L.a₁ (n + 1) y.2.1,
      along R r L.a₂ n y.2.2)
  map_add' x y := by
    simp only [Prod.fst_add, Prod.snd_add, map_add, Prod.mk_add_mk, add_sub_add_comm]
    rw [add_add_add_comm]
  map_smul' m y := by
    simp only [Prod.smul_fst, Prod.smul_snd, map_smul, RingHom.id_apply, ← smul_add, ← smul_sub]
    rfl

theorem border_v (n) (y) : (border R r L n y).1 =
    along R r L.a₀ (n + 2) y.1 + across R (n + 2) L.ends y.2.1 := rfl

theorem border_e (n) (y) : (border R r L n y).2.1 =
    across R (n + 1) L.sides y.2.2 - along R r L.a₁ (n + 1) y.2.1 := rfl

theorem border_c (n) (y) : (border R r L n y).2.2 = along R r L.a₂ n y.2.2 := rfl

variable [∀ n, Finite (Orbits G (H R n))]

theorem border_squared (n) (x) : border R r L n (border R r L (n + 1) x) = 0 := by
  apply Prod.ext
  · rw [border_v, border_v, border_e, map_add, map_sub, along_squared,
      vertical_zero L.ends_sides, interchange R r _ L.ends_equivariant, zero_add,
      zero_sub, add_neg_cancel, Prod.fst_zero]
  apply Prod.ext
  · rw [border_e, border_c, border_e, map_sub, along_squared,
      interchange R r _ L.sides_equivariant, sub_zero, sub_self]
    rfl
  rw [border_c, border_c, along_squared]
  rfl

theorem block_cycle (n) {m : ℤ} (hm : m ≠ 0) {x y}
    (h : border R r L (n + 1) y = m • x) : border R r L n x = 0 := by
  have hz := border_squared R r L n y
  rw [h, map_smul, smul_eq_zero_iff_right hm] at hz
  exact hz

end TopologyByExample.TriangleGroups.Dual.Twisted
