/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Edges.Criterion
public import TopologyByExample.Theorems.CommutingPairs.Cochain

/-!
# A group cocycle from two crossed homomorphisms

The twists cancel when we take products. On the chosen commuting
pairs every entry has a factor two, so the normalisation by four
leaves integral values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

variable {H : Type*} [Group H] {s : H → F}

/-- Product cocycle, normalised for even values on the circuits. -/
def cup (t u : Crossed s) (g h : H) : ℚ :=
  ((t.val g * sign (s g) * u.val h : ℤ) : ℚ) / 4

theorem cup_cocycle (hs : Character s) (t u : Crossed s) : Cocycle (cup t u) := by
  intro g h k
  have e : t.val g * sign (s g) * u.val h + t.val (g * h) * sign (s (g * h)) * u.val k =
      t.val g * sign (s g) * u.val (h * k) + t.val h * sign (s h) * u.val k := by
    rw [t.mul, hs g h, sign_add, u.mul]
    linear_combination t.val h * sign (s h) * u.val k * sign_sq (s g)
  unfold cup
  rw [← add_div, ← add_div, ← Int.cast_add, ← Int.cast_add, e]

/-- One entry of the evaluation matrix. -/
def minor (m : Fin 3 → Fin 3 → ℤ) (i j : Fin 3) : ℤ :=
  m 0 0 * m i j - m 0 j * m i 0

theorem minor_even (m : Fin 3 → Fin 3 → ℤ)
    (h : minors (fun j ↦ (m 0 j : F)) (fun j ↦ (m 1 j : F)) (fun j ↦ (m 2 j : F)) = 0) :
    (minor m 1 1 : F) + minor m 2 2 = 0 := by
  simp only [minor, Int.cast_sub, Int.cast_mul]
  unfold minors at h
  grind

theorem minor_initial (m : Fin 3 → Fin 3 → ℤ)
    (h : ∀ i j, (m i j : F) = if i = j then 1 else 0) :
    (minor m 1 1 : F) = 1 ∧ (minor m 1 2 : F) = 0 ∧
      (minor m 2 1 : F) = 0 ∧ (minor m 2 2 : F) = 1 := by
  simp [minor, h]

namespace Criterion

variable (D : Criterion H)

/-- The evaluation matrices for all the endomorphisms. -/
theorem evaluation (f : H →* H) : ∃ m : Fin 3 → Fin 3 → ℤ,
    (∀ i j, cup (D.t 0) (D.t i) (f (D.p 0)) (f (D.p j)) -
      cup (D.t 0) (D.t i) (f (D.p j)) (f (D.p 0)) = (minor m i j : ℚ)) ∧
    (minor m 1 1 : F) + minor m 2 2 = 0 ∧
    (f = MonoidHom.id H → ∀ i j, (m i j : F) = if i = j then 1 else 0) := by
  obtain ⟨m, hm, h, hi⟩ := D.values f
  refine ⟨m, fun i j ↦ ?_, minor_even m h, hi⟩
  simp only [cup, hm, D.zero, sign_zero, minor]
  push_cast
  ring

end Criterion

end TopologyByExample.PolygonCover
