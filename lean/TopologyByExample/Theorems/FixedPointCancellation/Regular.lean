/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Logic.Relation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# Regular linear germs and polygonal paths

A regular linear map has no kernel and no nonzero fixed vector.
Finite chains of regular line segments will be realized by compactly
supported modifications of the original homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E F : Type} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

/-- An invertible germ with isolated fixed point in finite dimensions. -/
structure Regular (A : E →ₗ[ℝ] E) : Prop where
  /-- Trivial kernel. -/
  ker : ∀ x, A x = 0 → x = 0
  /-- No fixed directions. -/
  fixed : ∀ x, A x = x → x = 0

variable {A B C : E →ₗ[ℝ] E}

theorem Regular.injective (h : Regular A) : Injective A :=
  (injective_iff_map_eq_zero A).mpr h.ker

theorem Regular.sub_injective (h : Regular A) : Injective ((LinearMap.id - A) : E →ₗ[ℝ] E) := by
  refine (injective_iff_map_eq_zero _).mpr fun x hx ↦ ?_
  exact h.fixed x (sub_eq_zero.mp hx).symm

/-- The line between two linear endomorphisms. -/
def blend (A B : E →ₗ[ℝ] E) (t : ℝ) := (1 - t) • A + t • B

theorem blend_apply (A B : E →ₗ[ℝ] E) (t : ℝ) (x : E) :
    blend A B t x = (1 - t) • A x + t • B x := rfl

theorem blend_start (A B : E →ₗ[ℝ] E) : blend A B 0 = A := by simp [blend]

theorem blend_finish (A B : E →ₗ[ℝ] E) : blend A B 1 = B := by simp [blend]

theorem blend_same (A : E →ₗ[ℝ] E) (t : ℝ) : blend A A t = A := by
  rw [blend, ← add_smul, sub_add_cancel, one_smul]

theorem blend_delta (A B : E →ₗ[ℝ] E) (s t : ℝ) (x : E) :
    blend A B t x - blend A B s x = (t - s) • (B x - A x) := by
  rw [blend_apply, blend_apply]
  module

/-- The whole segment from A to B consists of regular maps. -/
def Leg (A B : E →ₗ[ℝ] E) : Prop := ∀ t ∈ Icc (0:ℝ) 1, Regular (blend A B t)

/-- Polygonal connectedness in the space of regular linear maps. -/
def Connects (A B : E →ₗ[ℝ] E) : Prop := Relation.TransGen Leg A B

theorem Leg.left (h : Leg A B) : Regular A := by
  simpa only [blend_start] using h 0 (left_mem_Icc.mpr zero_le_one)

theorem Leg.right (h : Leg A B) : Regular B := by
  simpa only [blend_finish] using h 1 (right_mem_Icc.mpr zero_le_one)

theorem Leg.symm (h : Leg A B) : Leg B A := by
  rintro t ⟨ht, ht'⟩
  have h' := h (1 - t) ⟨by linarith, by linarith⟩
  rwa [blend, sub_sub_cancel, add_comm] at h'

theorem Leg.connects (h : Leg A B) : Connects A B := Relation.TransGen.single h

theorem Regular.stay (h : Regular A) : Connects A A :=
  Leg.connects fun t _ ↦ by rwa [blend_same]

theorem Connects.trans (h : Connects A B) (h' : Connects B C) : Connects A C :=
  Relation.TransGen.trans h h'

theorem Connects.symm (h : Connects A B) : Connects B A := by
  unfold Connects at *
  induction h with
  | single hs => exact .single hs.symm
  | tail _ hs ih => exact .head hs.symm ih

theorem Connects.map (f : (E →ₗ[ℝ] E) → (F →ₗ[ℝ] F))
    (hf : ∀ A B, Leg A B → Leg (f A) (f B)) (h : Connects A B) :
    Connects (f A) (f B) := Relation.TransGen.lift f hf A B h

end TopologyByExample.FixedPointIndex.Cancellation
