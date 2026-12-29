/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Orientation
public import TopologyByExample.Theorems.TriangleGroups.Dual.Compatible

/-!
# From prism coefficients to differences on the dual graph

The two families of coefficients on prisms satisfy the vertex sums
and the mixed square relation. After applying the orientations, these
are precisely the compatibility conditions for integration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open Finset

/-- The three incidence relations for the prism coefficients. -/
structure Balance (t u : Signature) (A : Type*) [AddCommGroup A] where
  /-- Edge times chamber. -/
  fst : Edge t → u.W → A
  /-- Chamber times edge. -/
  snd : t.W → Edge u → A
  /-- Incidence at vertex times chamber. -/
  fst_sum : ∀ y (d : t.D) (i : Fin 3), ∑ k ∈ range (t.n i),
    (fst (edge (around d i k).val (i + 1)) y - fst (edge (around d i k).val (i + 2)) y) = 0
  /-- Incidence at chamber times vertex. -/
  snd_sum : ∀ x (e : u.D) (j : Fin 3), ∑ k ∈ range (u.n j),
    (snd x (edge (around e j k).val (j + 1)) - snd x (edge (around e j k).val (j + 2))) = 0
  /-- Incidence at edge times edge. -/
  mixed : ∀ x y i j, snd x (edge y j) + snd (x * t.s i) (edge y j) =
    fst (edge x i) y + fst (edge x i) (y * u.s j)

variable {t u : Signature} {A : Type*} [AddCommGroup A]

/-- Parity of a pair of chambers. -/
def phase (x : t.W) (y : u.W) : ℤ := sign x * sign y

theorem phase_left (x : t.W) (y : u.W) (i : Fin 3) : phase (x * t.s i) y = -phase x y := by
  simp [phase]

theorem phase_right (x : t.W) (y : u.W) (j : Fin 3) : phase x (y * u.s j) = -phase x y := by
  simp [phase]

theorem phase_cancel (x : t.W) (y : u.W) (a : A) : phase x y • phase x y • a = a := by
  rw [smul_smul, phase, mul_mul_mul_comm, sign_square, sign_square, one_mul, one_smul]

namespace Balance

variable (F : Balance t u A)

/-- Weights on the first chamber graph. -/
def first (y : u.W) : Weight t A := signed fun e ↦ sign y • F.fst e y

/-- Weights on the second chamber graph. -/
def second (x : t.W) : Weight u A := signed fun e ↦ sign x • F.snd x e

theorem first_val (x y i) : (F.first y).val x i = phase x y • F.fst (edge x i) y := by
  simp only [first, signed, smul_smul, phase]

theorem second_val (x y j) : (F.second x).val y j = phase x y • F.snd x (edge y j) := by
  simp only [second, signed, smul_smul, phase, mul_comm]

theorem first_closed (y) : (F.first y).Closed := by
  apply signed_closed
  intro d i
  simp only [← smul_sub, ← Finset.smul_sum, F.fst_sum, smul_zero]

theorem second_closed (x) : (F.second x).Closed := by
  apply signed_closed
  intro e j
  simp only [← smul_sub, ← Finset.smul_sum, F.snd_sum, smul_zero]

theorem compatible (x y i j) :
    (F.first y).val x i + (F.second (x * t.s i)).val y j =
      (F.second x).val y j + (F.first (y * u.s j)).val x i := by
  rw [first_val, first_val, second_val, second_val, phase_left, phase_right, neg_smul,
    neg_smul, ← sub_eq_add_neg, ← sub_eq_add_neg, ← smul_sub, ← smul_sub]
  exact congrArg (phase x y • ·) (sub_eq_sub_iff_add_eq_add.mpr (F.mixed x y i j).symm)

theorem potential : ∃ p : t.W → u.W → A,
    (∀ x y i, p x y - p (x * t.s i) y = phase x y • F.fst (edge x i) y) ∧
    (∀ x y j, p x y - p x (y * u.s j) = phase x y • F.snd x (edge y j)) := by
  simpa only [first_val, second_val] using Weight.integrate_product
    F.first F.second F.first_closed F.second_closed F.compatible

end Balance

end TopologyByExample.TriangleGroups.Dual
