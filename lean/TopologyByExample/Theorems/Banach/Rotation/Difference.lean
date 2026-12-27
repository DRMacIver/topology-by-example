/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Linarith

/-!
# Third differences and paired operators

For a function vanishing at the origin, the third difference measures
the failure of its second difference to be additive. An identity between
two operators on the second difference transfers all three arguments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [AddCommGroup E]

/-- The mixed difference at the origin of a function vanishing there. -/
def mixed (F : E → ℝ) (x y : E) : ℝ := F (x + y) - F x - F y

/-- Failure of additivity in the first slot. -/
def third (F : E → ℝ) (x y z : E) : ℝ := mixed F (x + y) z - mixed F x z - mixed F y z

theorem mixed_comm (F : E → ℝ) (x y : E) : mixed F x y = mixed F y x := by
  unfold mixed
  rw [add_comm x y]
  abel

theorem third_cycle (F : E → ℝ) (x y z : E) :
    third F x y z = third F y z x := by
  unfold third mixed
  abel_nf

theorem third_swap (F : E → ℝ) (x y z : E) :
    third F x y z = third F y x z := by
  unfold third
  rw [add_comm x y]
  abel

theorem third_zero {F : E → ℝ} (hf : F 0 = 0) (x y : E) : third F x y 0 = 0 := by
  simp [third, mixed, hf]

/-- If the third differences do not distinguish two directions, they
vanish in the difference of those directions. -/
theorem third_sub {F : E → ℝ} (hf : F 0 = 0) {u v : E}
    (h : ∀ x y, third F x y u = third F x y v) (x y : E) :
    third F x y (u - v) = 0 := by
  have h₁ := h (x - v) y
  have h₂ := h (-v) y
  unfold third mixed at *
  abel_nf at h₁ h₂ ⊢
  simp only [neg_smul, one_smul, two_smul] at h₁ h₂ ⊢
  linarith

variable [Module ℝ E] {F : E → ℝ} {T S : E →ₗ[ℝ] E}

/-- Duality of two operators for a mixed difference. -/
def Paired (F : E → ℝ) (T S : E →ₗ[ℝ] E) : Prop :=
  ∀ x y, mixed F x (T y) = mixed F (S x) y

theorem Paired.symm (h : Paired F T S) : Paired F S T := by
  intro x y
  rw [mixed_comm, ← h, mixed_comm]

theorem Paired.transfer (h : Paired F T S) (x y z : E) :
    third F x y (T z) = third F (S x) (S y) z := by
  unfold third
  rw [h, h, h, map_add]

/-- On the range of the first operator, the second operator preserves
the third difference upon simultaneous application in all three slots. -/
theorem Paired.third_eq (h : Paired F T S) (x y z : E) :
    third F x y (T z) = third F (S x) (S y) (S (T z)) := by
  calc
    _ = third F (S y) z (S x) := (h.transfer x y z).trans (third_cycle _ _ _ _)
    _ = third F (T (S y)) (T z) x := h.symm.transfer (S y) z x
    _ = third F (T z) x (T (S y)) := third_cycle _ _ _ _
    _ = third F (S (T z)) (S x) (S y) := h.transfer _ _ _
    _ = _ := third_cycle _ _ _ _

end TopologyByExample.Banach.Rotation
